"""A book put together from its pieces: printed pages in the facsimile, a page each in the optimized edition."""

from __future__ import annotations

import importlib.util
import re
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from test_contents import pdf_of  # noqa: E402

from books import BookError, bind_facsimile, bind_optimized, contained, printed_pages  # noqa: E402
from contents import link_contents  # noqa: E402

FRONT = """% ===== page I (contents) =====
\\bookpart { \\markup "1 Largo . . . 1" }
"""


class Pieces(unittest.TestCase):
    def test_a_book_names_its_pieces_in_order(self):
        related = [{"relation": "contains", "piece": "b"}, {"relation": "based-on", "piece": "x"}]
        related.append({"relation": "contains", "piece": "a"})
        self.assertEqual(contained({"related": related}), ["b", "a"])
        self.assertEqual(contained({}), [])

    def test_the_printed_pages_of_a_piece(self):
        self.assertEqual([list(printed_pages(said)) for said in ("4", "6-8")], [[4], [6, 7, 8]])


@unittest.skipUnless(
    importlib.util.find_spec("pypdf") and importlib.util.find_spec("pypdfium2"), "needs pypdf and pypdfium2"
)
class Binding(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.out = self.root / "book.pdf"
        self.contents = [(60, 660, "1 Largo . . . . .", "1"), (60, 640, "2 Vivace . . . .", "3")]

    def export(self, text: str, to: Path) -> None:
        """Stands in for Euterpes: a page for each \\bookpart, with its words, and one of music."""
        if "(contents)" in text:
            pages = [self.contents]
        else:
            pages = [[(300, 20, number, "")] for number in re.findall(r'"(\d+)"', text)] or [[]] * text.count("\\bookpart")
        pdf_of(to, [*pages, [(60, 700, "music", "")]])

    def piece(self, name: str, *pages: str) -> Path:
        return pdf_of(self.root / f"{name}.pdf", [[(60, 500, page, "")] for page in pages])

    def words(self) -> list[str]:
        import pypdfium2

        document = pypdfium2.PdfDocument(self.out)
        try:
            return [" ".join(page.get_textpage().get_text_range().split()) for page in document]
        finally:
            document.close()

    def test_the_pieces_of_one_printed_page_stand_on_it_together(self):
        pieces = [("3", self.piece("a", "first")), ("3-4", self.piece("b", "second", "its end")), ("4", self.piece("c", "third"))]
        bind_facsimile(FRONT, pieces, self.out, self.export)
        self.assertEqual([page.split() for page in self.words()[1:]], [["first", "second"], ["its", "end", "third"]])

    def test_a_page_of_the_other_edition_is_not_counted(self):
        text = FRONT.replace("(contents)", "") + "%{ optimized only:\n\\bookpart { }\n%}\n"
        export = lambda _, to: pdf_of(to, [[], []])  # noqa: E731
        bind_facsimile(text, [("3", self.piece("a", "first"))], self.out, export)
        self.assertEqual(self.words(), ["", "first"])

    def test_a_print_without_front_pages_begins_with_the_music(self):
        text = "%{ optimized only:\n" + FRONT + "%}\n"
        export = lambda _, to: pdf_of(to, [[(60, 700, "music", "")]])  # noqa: E731
        bind_facsimile(text, [("3", self.piece("a", "first")), ("4", self.piece("b", "second"))], self.out, export)
        self.assertEqual(self.words(), ["first", "second"])

    def test_a_missing_page_is_an_error(self):
        with self.assertRaisesRegex(BookError, "stands on page 5, after page 3"):
            bind_facsimile(FRONT, [("3", self.piece("a", "first")), ("5", self.piece("b", "second"))], self.out, self.export)
        with self.assertRaisesRegex(BookError, "has 1 pages, the print 2"):
            bind_facsimile(FRONT, [("3-4", self.piece("a", "first"))], self.out, self.export)

    def test_only_the_contents_page_gets_links(self):
        from pypdf import PdfReader, PdfWriter
        from pypdf.generic import ArrayObject, NameObject

        def with_empty_lists(pdf: Path) -> Path:  # as Euterpes writes every page
            writer = PdfWriter(clone_from=pdf)
            for page in writer.pages:
                page[NameObject("/Annots")] = writer._add_object(ArrayObject())
            writer.write(pdf)
            return pdf

        def export(text: str, to: Path) -> None:
            self.export(text, to)
            with_empty_lists(to)

        pieces = [with_empty_lists(piece) for piece in (self.piece("a", "first", "its end"), self.piece("b", "second"))]
        link_contents(self.out, bind_optimized(FRONT, pieces, self.out, export))
        self.assertEqual([len(page.annotations or []) for page in PdfReader(self.out).pages], [2, 0, 0, 0])

    def test_every_piece_begins_the_page_the_contents_name(self):
        pieces = [self.piece("a", "first", "its end"), self.piece("b", "second")]
        named = bind_optimized(FRONT, pieces, self.out, self.export)
        self.assertEqual(self.words()[1:], ["first 1", "its end 2", "second 3"])
        self.assertTrue(named.endswith("% ===== page 3 =====\n"))
        with self.assertRaisesRegex(BookError, "the contents page says"):
            bind_optimized(FRONT, pieces[1:] * 2, self.out, self.export)


if __name__ == "__main__":
    unittest.main()
