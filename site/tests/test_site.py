"""Tests of the built site. Everything is built from made-up data (fixture.py) in temporary folders.

    python -m unittest discover -s site/tests -v
"""

from __future__ import annotations

import contextlib
import io
import json
import re
import sys
import tempfile
import unittest
from datetime import date
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]

import fixture  # noqa: E402
from build_site import BuildError, build  # noqa: E402
from library import _REQUIRED, LibraryError, full_name, load, long_date  # noqa: E402
from search import fold, matches  # noqa: E402

DUET = "testperson-etude-for-two-testers"
HANON = "hanon-the-virtuoso-pianist-"


class Document(HTMLParser):
    """The links and the readable text of one page."""

    def __init__(self, path: Path) -> None:
        super().__init__()
        self.links: list[str] = []
        self.ids: set[str] = set()
        self.words: list[str] = []
        self._quiet = 0
        self.source = path.read_text(encoding="utf-8")
        self.feed(self.source)
        self.text = " ".join("".join(self.words).split())

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        self._quiet += tag in ("script", "style")
        if "id" in attrs:
            self.ids.add(attrs["id"])
        for name in ("href", "src"):
            if attrs.get(name):
                self.links.append(attrs[name])
        if tag in ("p", "li", "h1", "h2", "h3", "th", "td", "br"):
            self.words.append(" ")

    def handle_endtag(self, tag):
        self._quiet -= tag in ("script", "style")

    def handle_data(self, data):
        if not self._quiet:
            self.words.append(data)


def quietly(*args, **kwargs):
    with contextlib.redirect_stdout(io.StringIO()):
        return build(*args, **kwargs)


def broken_links(site: Path) -> list[str]:
    """Relative links (and #anchors) that do not lead to anything in the built site."""
    broken = []
    documents = {path: Document(path) for path in site.rglob("*.html")}
    for path, document in documents.items():
        if path.name == "404.html":  # its links start at the published site's root
            continue
        for link in document.links:
            parts = urlsplit(link)
            if parts.scheme or parts.netloc:
                continue
            if parts.path.startswith("/"):
                broken.append(f"{path.name}: {link} is not relative")
                continue
            target = (path.parent / unquote(parts.path)).resolve() if parts.path else path.resolve()
            if not target.is_file():
                broken.append(f"{path.name}: {link}")
            elif parts.fragment and target.suffix == ".html":
                if parts.fragment not in documents[target].ids:
                    broken.append(f"{path.name}: {link} has no such anchor")
    return broken


class BuiltSite(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        root = Path(cls.temp.name).resolve()
        cls.data = fixture.write(root / "data")
        cls.site = root / "site"
        quietly(cls.data, cls.site, base_path="/Library", year=2026)

    @classmethod
    def tearDownClass(cls):
        cls.temp.cleanup()

    def page(self, name: str) -> Document:
        return Document(self.site / name)

    def test_every_relative_link_leads_somewhere(self):
        self.assertEqual(broken_links(self.site), [])

    def test_every_piece_person_and_term_has_a_page(self):
        library = load(self.data)
        for piece_id in library.pieces:
            self.assertTrue((self.site / "piece" / f"{piece_id}.html").is_file())
        for person_id in library.people:
            self.assertTrue((self.site / "person" / f"{person_id}.html").is_file())
        self.assertTrue((self.site / "instrument" / "keyboard.html").is_file())

    def test_a_piece_by_two_people_is_listed_under_both_with_a_link_to_the_other(self):
        for person, other in (("testperson-ada", "exemplo-berta"), ("exemplo-berta", "testperson-ada")):
            document = self.page(f"person/{person}.html")
            self.assertIn(f"../piece/{DUET}.html", document.links)
            self.assertIn(f"../person/{other}.html", document.links)

    def test_related_pieces_show_from_both_ends(self):
        self.assertIn("Arranged as Étude for Two Testers, for violins", self.page(f"piece/{DUET}.html").text)
        self.assertIn("Arrangement of Étude for Two Testers", self.page(f"piece/{DUET}-violins.html").text)

    def test_files_are_copied_and_linked_only_if_present(self):
        with_pdf = self.page(f"piece/{HANON}01.html")
        folder = "../pieces/h/hanon-charles-louis/exercises/the-virtuoso-pianist"
        for name in (f"{HANON}01.pdf", f"{HANON}01.zip", f"{HANON}01.ly", "metadata.json"):
            self.assertIn(f"{folder}/01/{name}", with_pdf.links)
        without = self.page(f"piece/{HANON}02.html")
        self.assertIn("No PDF is published yet.", without.text)
        self.assertNotIn(f"{folder}/02/{HANON}02.pdf", without.links)
        self.assertNotIn("(zip)", without.text)
        self.assertIn(f"{folder}/02/{HANON}02.ly", without.links)

    def test_a_piece_of_a_book_offers_its_optimized_pdf_first(self):
        with tempfile.TemporaryDirectory() as temp:
            data = fixture.write(Path(temp).resolve() / "data")
            records = json.loads((data / "catalogue.json").read_text(encoding="utf-8"))
            study, book = (next(r for r in records if r["id"] == f"{HANON}{n}") for n in ("01", "02"))
            book["related"] = [{"relation": "contains", "piece": study["id"]}]
            (data / "catalogue.json").write_text(json.dumps(records), encoding="utf-8")
            for record in (study, book):
                for suffix in (".pdf", "-optimized.pdf"):
                    (data / record["path"] / f"{record['id']}{suffix}").write_bytes(b"%PDF-1.4\n")
            site = Path(temp) / "site"
            quietly(data, site, year=2026)
            pdfs = {r["id"]: [link.rsplit("/", 1)[1] for link in Document(site / "piece" / f"{r['id']}.html").links
                              if link.startswith("../pieces/") and link.endswith(".pdf")] for r in (study, book)}  # fmt: skip
            text = Document(site / "piece" / f"{study['id']}.html").text
        self.assertEqual(pdfs[study["id"]], [f"{study['id']}-optimized.pdf", f"{study['id']}.pdf"])
        self.assertEqual(pdfs[book["id"]], [f"{book['id']}.pdf", f"{book['id']}-optimized.pdf"])
        self.assertLess(text.index("Download the PDF (optimized)"), text.index("Download the PDF (facsimile)"))

    def test_a_piece_page_says_where_it_comes_from(self):
        document = self.page(f"piece/{DUET}.html")
        for words in ("Zwei Etüden", "Example Press", "1925", "E.P. 1", "Copyright 1925 by Example Press", "1-4",
                      "Internet Archive", "Take only an item offered as a free download",
                      fixture.HASH, "Test Transcriber", "9 December 2026", "Not yet reviewed", "2.24.0",
                      "0.0.0-test", "F sharp minor"):  # fmt: skip
            self.assertIn(words, document.text)
        self.assertIn("https://archive.org/details/test-scan", document.links)
        self.assertIn("https://archive.org/download/test-scan/test-scan.pdf", document.links)
        self.assertIn("https://archive.org/about/terms", document.links)
        self.assertNotIn("Download the scan", self.page(f"piece/{DUET}-violins.html").text)
        self.assertIn("New York", self.page(f"piece/{HANON}01.html").text)
        undated = self.page(f"piece/{DUET}-violins.html")
        self.assertIn("Test Reviewer", undated.text)
        self.assertIn("TEST DATA: no year is printed", undated.text)

    def test_the_catalogue_fields_are_the_schemas(self):
        schema = json.loads((HERE.parent.parent / "schema" / "metadata.schema.json").read_text(encoding="utf-8"))
        expected = {"path", "life70_free_from"}
        required = {"path"}
        for name, spec in schema["properties"].items():
            if name in ("source", "scan", "transcription"):
                expected |= {f"{name}_{field}" for field in spec["properties"]}
                required |= {f"{name}_{field}" for field in spec["required"]}
            else:
                expected.add(name)
                required |= {name} & set(schema["required"])
        used = {key for record in fixture.records() for key in record}
        self.assertEqual(used, expected)
        self.assertEqual(schema["properties"]["source"]["oneOf"], [{"required": ["published"]}, {"required": ["undated"]}])
        # The site insists on what the schema requires; reviewed_by may be an empty list.
        self.assertEqual(set(_REQUIRED), required - {"transcription_reviewed_by"})

    def test_the_catalogue_is_one_table_with_an_address_for_everything(self):
        rows = json.loads((self.site / "catalogue.json").read_text(encoding="utf-8"))
        self.assertEqual(sorted(row["id"] for row in rows), sorted(load(self.data).pieces))
        self.assertEqual({tuple(row) for row in rows}, {tuple(rows[0])})  # the same columns in every row
        for row in rows:
            for column in ("page", "metadata", "ly", "pdf"):
                if row[column] is not None:
                    self.assertTrue((self.site / unquote(row[column])).is_file(), row[column])
        self.assertEqual([row["id"] for row in rows if row["pdf"]], [f"{HANON}01"])
        # Where a piece comes from is in its own record, and no page carries the table inside it.
        self.assertNotIn(fixture.HASH, (self.site / "catalogue.json").read_text(encoding="utf-8"))
        for name in ("index.html", "pieces.html"):
            self.assertNotIn('"search":', self.page(name).source)
            self.assertNotIn("&quot;search&quot;", self.page(name).source)

    def test_copyright_warnings(self):
        self.assertIn("It is free there from 1 January 2061.", self.page(f"piece/{DUET}.html").text)
        self.assertIn("is not known", self.page(f"piece/{DUET}-violins.html").text)
        self.assertNotIn("Copyright warning", self.page(f"piece/{HANON}01.html").text)

    def test_previous_and_next_within_a_work(self):
        links = self.page(f"piece/{HANON}02.html").links
        self.assertIn(f"../piece/{HANON}01.html", links)
        self.assertIn(f"../piece/{HANON}03.html", links)
        self.assertNotIn(f"../piece/{HANON}00.html", links)

    def test_a_broader_term_lists_the_narrower_ones(self):
        self.assertIn(f"../piece/{HANON}01.html", self.page("instrument/keyboard.html").links)

    def test_a_period_says_its_years_once_and_links_to_wikipedia_if_told(self):
        romantic, later = (self.page(f"period/{name}.html") for name in ("romantic", "early-20th-century"))
        self.assertIn("1820–1910. Test note on romantic. More on Wikipedia.", romantic.text)
        self.assertIn("https://example.org/romantic", romantic.links)
        self.assertNotIn("Wikipedia", later.text)

    def test_the_search_script_is_exported_and_no_page_needs_a_server(self):
        self.assertTrue(list((self.site / "_rational" / "c").glob("*.js")))
        self.assertTrue((self.site / "_rational" / "islands.js").is_file())
        self.assertNotIn('"page":', self.page("index.html").source)
        self.assertTrue((self.site / ".nojekyll").is_file())

    def test_the_404_page_links_from_the_published_root(self):
        document = self.page("404.html")
        self.assertIn("/Library/index.html", document.links)
        self.assertTrue(any(link.startswith("/Library/_rational/theme.css") for link in document.links))

    def test_about_says_how_to_submit_a_piece(self):
        repository = "https://example.org/library"
        with tempfile.TemporaryDirectory() as temp:
            quietly(self.data, Path(temp) / "site", repository=repository, year=2030)
            about = Document(Path(temp) / "site" / "about.html")
        self.assertIn("How to submit a piece", about.text)
        self.assertEqual(about.text.count("in 2030: 1934 or earlier"), 2)  # the rule and the first step
        self.assertIn("Scans are accepted from Internet Archive", about.text)
        for link in (repository, f"{repository}/blob/main/CONTRIBUTING.md", f"{repository}/issues"):
            self.assertIn(link, about.links)
        self.assertNotIn("How to submit a piece", self.page("about.html").text)  # nowhere to submit it to

    def test_search_engines_are_told_of_every_page_and_pdf(self):
        address = "https://scores.example"
        with tempfile.TemporaryDirectory() as temp:
            site = Path(temp) / "site"
            quietly(self.data, site, site_url=address, year=2026)
            robots, sitemap = ((site / name).read_text(encoding="utf-8") for name in ("robots.txt", "sitemap.xml"))
            page = (site / "piece" / f"{HANON}01.html").read_text(encoding="utf-8")
            home = (site / "index.html").read_text(encoding="utf-8")
            listed = re.findall(r"<loc>(.*?)</loc>", sitemap)
            for url in listed:
                path = unquote(url.removeprefix(f"{address}/")) or "index.html"
                self.assertTrue((site / path).is_file(), url)
            pages = {path.relative_to(site).as_posix() for path in site.rglob("*.html")}
        self.assertEqual(len(listed), len(set(listed)))
        self.assertEqual(sum(url.endswith(".pdf") for url in listed), 1)
        self.assertEqual(len(listed), len(pages - {"404.html"}) + 1)
        self.assertIn(f"Sitemap: {address}/sitemap.xml", robots)
        self.assertIn(f'<link rel="canonical" href="{address}/">', home)
        self.assertIn(f'<link rel="canonical" href="{address}/piece/{HANON}01.html">', page)
        data = json.loads(re.search(r'<script type="application/ld\+json">(.*?)</script>', page)[1])
        self.assertEqual((data["@type"], data["name"]), ("SheetMusic", "The Virtuoso Pianist, Exercise No. 1"))
        self.assertEqual(data["author"][0]["name"], "Charles-Louis Hanon")
        self.assertIn(data["encoding"][0]["contentUrl"], listed)
        self.assertFalse((self.site / "sitemap.xml").exists())  # nor a word of it where no address is given
        self.assertNotIn("canonical", self.page("index.html").source)

    def test_a_piece_is_called_by_its_work_and_number(self):
        for work, title, number, name in (
            ("Studies", "No. 5", "Op. 45 No. 5", "Studies, Op. 45, No. 5"),
            ("Exercises, Book II", "No. 8", "Op. 33, Book II, No. 8", "Exercises, Book II, Op. 33, No. 8"),
            ("Concerto", "Concerto", "RV 428", "Concerto, RV 428"),
            ("Method", "Part 1", None, "Method, Part 1"),
        ):
            with self.subTest(name):
                self.assertEqual(full_name({"work": work, "title": title, "catalogue_number": number}), name)
        source = self.page(f"piece/{DUET}.html").source
        self.assertIn("<title>Étude for Two Testers, Op. 1 – ", source)

    def test_test_data_is_labelled(self):
        for name in ("index.html", f"piece/{DUET}.html", "404.html"):
            self.assertIn("TEST DATA", self.page(name).text)

    def test_rebuilding_replaces_the_old_site(self):
        stale = self.site / "piece" / "gone.html"
        stale.write_text("old", encoding="utf-8")
        quietly(self.data, self.site, base_path="/Library", year=2026)
        self.assertFalse(stale.exists())


class EmptyAndBrokenLibraries(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name).resolve()
        self.data = self.root / "data"
        self.data.mkdir()
        self.out = self.root / "site"

    def check_empty(self):
        library = quietly(self.data, self.out)
        self.assertEqual(library.pieces, {})
        home = Document(self.out / "index.html")
        self.assertIn("No pieces are published yet.", home.text)
        self.assertNotIn("TEST DATA", home.text)
        self.assertIn("Nothing here yet.", Document(self.out / "forms.html").text)
        self.assertEqual(broken_links(self.out), [])

    def test_missing_catalogue_and_vocabulary(self):
        self.check_empty()

    def test_empty_files(self):
        (self.data / "catalogue.json").write_text("", encoding="utf-8")
        (self.data / "vocabulary").mkdir()
        (self.data / "vocabulary" / "forms.json").write_text("", encoding="utf-8")
        self.check_empty()

    def test_empty_list(self):
        (self.data / "catalogue.json").write_text("[]\n", encoding="utf-8")
        self.check_empty()

    def test_without_a_vocabulary_ids_are_made_readable(self):
        fixture.write(self.data)
        for path in (self.data / "vocabulary").glob("*.json"):
            if path.name != "sources.json":  # the list of sources must stay: it guards every scan
                path.unlink()
        quietly(self.data, self.out)
        self.assertIn("Early 20th century", Document(self.out / "periods.html").text)
        self.assertEqual(broken_links(self.out), [])

    def test_without_the_sources_list_a_piece_stops_the_build_by_name(self):
        fixture.write(self.data)
        (self.data / "vocabulary" / "sources.json").unlink()
        with self.assertRaisesRegex(LibraryError, "internet-archive"):
            quietly(self.data, self.out)

    def test_a_scan_host_off_the_list_stops_the_build(self):
        fixture.write(self.data)
        path = self.data / "catalogue.json"
        records = json.loads(path.read_text(encoding="utf-8"))
        records[0]["scan_url"] = "https://scores.example.org/scan.pdf"
        path.write_text(json.dumps(records), encoding="utf-8")
        with self.assertRaisesRegex(LibraryError, "scores.example.org"):
            quietly(self.data, self.out)

    def test_a_direct_file_off_the_list_stops_the_build(self):
        fixture.write(self.data)
        path = self.data / "catalogue.json"
        records = json.loads(path.read_text(encoding="utf-8"))
        records[0]["scan_file_url"] = "https://scores.example.org/scan.pdf"
        path.write_text(json.dumps(records), encoding="utf-8")
        with self.assertRaisesRegex(LibraryError, "scores.example.org"):
            quietly(self.data, self.out)

    def test_null_means_not_recorded(self):
        fixture.write(self.data)
        path = self.data / "catalogue.json"
        records = json.loads(path.read_text(encoding="utf-8"))
        optional = ("original_title", "work_form", "number", "catalogue_number", "composed", "period",
                    "techniques", "key", "time", "tempo", "related", "tags", "notes",
                    "source_place", "source_plate", "source_copyright_notice", "scan_file_url",
                    "transcription_euterpes")  # fmt: skip
        records = [{**record, **{field: None for field in optional}} for record in records]
        path.write_text(json.dumps(records), encoding="utf-8")
        quietly(self.data, self.out)
        self.assertNotIn("None", Document(self.out / "piece" / f"{DUET}.html").text)

    def test_text_from_the_catalogue_is_escaped(self):
        fixture.write(self.data)
        path = self.data / "catalogue.json"
        records = json.loads(path.read_text(encoding="utf-8"))
        records[0]["title"] = "<script>alert(1)</script>"
        path.write_text(json.dumps(records), encoding="utf-8")
        quietly(self.data, self.out)
        for name in ("index.html", "pieces.html", f"piece/{records[0]['id']}.html"):
            self.assertNotIn("<script>alert", (self.out / name).read_text(encoding="utf-8"))

    def test_unusable_records_are_refused_by_name(self):
        good = fixture.records()[0]
        for change in ({"source_edition": None}, {"source_published": None}, {"source_undated": "but it has a year"},
                       {"transcription_by": "one name, not a list"},
                       {"path": "../elsewhere"}, {"id": "Not An Id"}, {"form": "a/b"}):  # fmt: skip
            (self.data / "catalogue.json").write_text(json.dumps([{**good, **change}]), encoding="utf-8")
            with self.subTest(change=change), self.assertRaises(LibraryError):
                load(self.data)

    def test_a_listed_piece_without_its_score_stops_the_build(self):
        (self.data / "vocabulary").mkdir()
        (self.data / "vocabulary" / "sources.json").write_text(
            json.dumps({"terms": fixture.VOCABULARY["sources"]}, ensure_ascii=False), encoding="utf-8"
        )
        (self.data / "catalogue.json").write_text(json.dumps(fixture.records()[:1]), encoding="utf-8")
        with self.assertRaisesRegex(BuildError, "hanon-the-virtuoso-pianist-01"):
            quietly(self.data, self.out)

    def test_a_folder_of_something_else_is_not_deleted(self):
        self.out.mkdir()
        (self.out / "precious.txt").write_text("keep", encoding="utf-8")
        with self.assertRaises(BuildError):
            quietly(self.data, self.out)
        self.assertTrue((self.out / "precious.txt").is_file())


class PublishedPieces(unittest.TestCase):
    def test_every_edition_is_old_enough_or_says_that_it_has_no_year(self):
        latest = date.today().year - 96
        for piece in load(HERE.parent.parent).pieces.values():
            with self.subTest(piece=piece["id"]):
                self.assertLessEqual(piece.get("source_published") or latest, latest)


class SearchRules(unittest.TestCase):
    def found(self, text: str, query: str) -> bool:
        return matches(" " + fold(text) + " ", fold(query).split())

    def test_accents_punctuation_and_word_starts(self):
        self.assertTrue(self.found("Étude in F-sharp minor", "etude f sharp"))
        self.assertTrue(self.found("Étude in F-sharp minor", "ÉTU min"))
        self.assertFalse(self.found("Étude in F-sharp minor", "tude"))

    def test_numbers_are_whole_words(self):
        self.assertTrue(self.found("Hanon 05 5", "hanon 5"))
        self.assertFalse(self.found("Hanon 15 1928", "hanon 1"))

    def test_dates_are_written_out(self):
        self.assertEqual(long_date("2026-12-09"), "9 December 2026")
        self.assertEqual(long_date("c. 1900"), "c. 1900")


if __name__ == "__main__":
    unittest.main()
