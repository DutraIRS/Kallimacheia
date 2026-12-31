"""The pages of the site.

Every address ends in ``.html`` and every link is relative, so the exported site works under any
URL prefix, from any static server and from disk. Markup is plain HTML built with Rational's ``h``;
the look is the ``Style`` constants of ``styles.py``, compiled into each page.
"""

from __future__ import annotations

from collections.abc import Iterable
from datetime import date
from pathlib import Path
from typing import Any, ClassVar
from urllib.parse import quote

from rational import App, Page, h
from rational.seo import Seo, structured

from library import FACETS, Facet, Library, Person, Record, Work, full_name, long_date, plain_number
from search import PieceSearch
from styles import (ABOUT, ABOUT_P, BRAND, BUTTON, BUTTON_SIZE, BYLINE, CODE, COUNT, CRUMBS, CRUMBS_LIST, FILE_ITEM,
                    FILES, FLAG, FOOTER, LOGO, MASTHEAD, MENU, MENU_LINK, MENU_LINK_HERE, MENU_LIST, NEIGHBOURS,
                    NEIGHBOURS_LIST, NEIGHBOUR_LINK, OL, P, PAGE, PIECES, PIECE_ITEM, PIECE_TITLE, SEPARATOR, SHEET,
                    SITE_NAME, SITE_NAME_LINK, SKIP, STAVE, STAVE_LINE, TABLE, TD, TAGLINE, TEST_DATA, THEME, TH, TILE,
                    TILE_LINK, TILES, UL, WARNING)
from styles import h1, h2, h3, para, list_ol, list_ul  # noqa: F401  (the styled h() wrappers)

NAME = "Kallimacheia"
OFFER = "free sheet music (PDF)"
CATALOGUE = "catalogue.json"
# The fields of a catalogue record that go into catalogue.json as they are.
COLUMNS = (
    "title", "work", "number", "catalogue_number", "people", "form", "work_form", "instruments", "period",
    "techniques", "key", "time", "tempo", "composed", "tags", "source_publisher", "source_published",
    "life70_free_from",
)  # fmt: skip
CC0 = "https://creativecommons.org/publicdomain/zero/1.0/"
LILYPOND = "https://lilypond.org/"
EUTERPES = "https://dutrairs.github.io/Euterpes/"
RATIONAL_WEB = "https://github.com/DutraIRS/Rational-Web"

NAVIGATION = (
    ("Search", "index.html"),
    ("Composers", "composers.html"),
    *((facet.heading, f"{facet.name}.html") for facet in FACETS),
    ("All pieces", "pieces.html"),
    ("About", "about.html"),
)


def count(n: int, one: str = "piece", many: str | None = None) -> str:
    return f"{n} {one}" if n == 1 else f"{n} {many or one + 's'}"


def titled(*parts: str) -> str:
    """A page's title: what it holds first, the site's name last."""
    return " – ".join((*parts, NAME))


def joined(items: list[Any]) -> list[Any]:
    """``[a, ", ", b, " and ", c]``, for lists of links in a sentence."""
    out: list[Any] = []
    for i, item in enumerate(items):
        if i:
            out.append(" and " if i == len(items) - 1 else ", ")
        out.append(item)
    return out


class SitePage(Page):
    """What every page shares: relative links, the header, the breadcrumbs and the footer."""

    current: ClassVar[str] = ""  # the navigation entry this page belongs under

    @property
    def library(self) -> Library:
        return self.app.library  # type: ignore[union-attr]

    @property
    def year(self) -> int:
        return self.app.year  # type: ignore[union-attr]

    def url(self, path: str) -> str:
        """``path`` from this page: the export sets ``root_path`` to the way back to the site root."""
        return f"{self.request.scope.get('root_path', '').rstrip('/')}/{quote(path, safe='/#')}"

    # -- links -------------------------------------------------------------------------------------

    def link(self, text: Any, path: str, **attrs: Any) -> Any:
        return h("a", text, href=self.url(path), **attrs)

    def person_link(self, person: Person, text: str | None = None, **attrs: Any) -> Any:
        return self.link(text or person.label, f"person/{person.id}.html", **attrs)

    def term_link(self, facet: str, term_id: str, text: str | None = None, **attrs: Any) -> Any:
        one = next(f.one for f in FACETS if f.name == facet)
        term_id = self.library.resolve(facet, term_id)
        return self.link(text or self.library.label(facet, term_id), f"{one}/{term_id}.html", **attrs)

    # -- the frame around every page ---------------------------------------------------------------

    def frame(self, *content: Any, crumbs: Iterable[tuple[str, str | None]] = ()) -> Any:
        trail = list(crumbs)
        nav = [
            h("li", self.link(text, path, style=MENU_LINK_HERE if path == self.current else MENU_LINK,
                              aria_current="page" if path == self.current else None))
            for text, path in NAVIGATION
        ]
        return h(
            "div",
            h("a", "Skip to the content", href="#content", style=SKIP),
            para("TEST DATA: made-up records for testing the site. Not the library.", style=TEST_DATA)
            if self.library.is_test
            else None,
            h(
                "header",
                h(
                    "div",
                    h("img", src=self.url("static/logo.svg"), alt="", width=79, height=88, style=LOGO),
                    h(
                        "div",
                        para(self.link(NAME, "index.html", style=SITE_NAME_LINK), style=SITE_NAME),
                        para("A library of public-domain sheet music", style=TAGLINE),
                    ),
                    style=BRAND,
                ),
                h("div", [h("div", style=STAVE_LINE) for _ in range(5)], style=STAVE),
                style=MASTHEAD,
            ),
            h("nav", h("ul", nav, style=MENU_LIST), style=MENU, aria_label="Main"),
            h(
                "div",
                h(
                    "nav",
                    h("ol", [item for i, (text, path) in enumerate(trail)
                             for item in ([h("span", "›", style=SEPARATOR)] if i else [])
                             + [h("li", self.link(text, path) if path else text)]],
                       style=CRUMBS_LIST),
                    style=CRUMBS,
                    aria_label="You are here",
                )
                if trail
                else None,
                h("main", *content, id="content"),
                style=SHEET,
            ),
            h(
                "footer",
                para("Transcriptions free for anyone under ", h("a", "CC0 1.0", href=CC0), ". ",
                  self.link("About this library", "about.html"), ".", style=P),  # fmt: skip
                para("Proudly developed with ", h("a", "RationalWeb", href=RATIONAL_WEB), style=P),
                para(h("a", "Back to the top", href="#"), style=P),
                style=FOOTER,
            ),
        )

    # -- lists of pieces ---------------------------------------------------------------------------

    def protected(self, piece: Record) -> bool:
        """Still in copyright where it lasts 70 years after death."""
        free = piece.get("life70_free_from")
        return free is not None and free > self.year

    def flag(self, piece: Record) -> Any:
        if not self.protected(piece):
            return None
        return h("span", f"In copyright in some countries until {piece['life70_free_from']}.", style=FLAG)

    def piece_link(self, piece: Record, text: str | None = None, **attrs: Any) -> Any:
        return self.link(text or piece["title"], f"piece/{piece['id']}.html", **attrs)

    def item(self, piece: Record, *about: Any) -> Any:
        about = tuple(a for a in about if a)
        return h("li", self.piece_link(piece, style=PIECE_TITLE),
                 h("span", *about, style=ABOUT) if about else None, self.flag(piece))

    def techniques_of(self, piece: Record) -> str:
        return ", ".join(self.library.label("techniques", t) for t in piece.get("techniques") or [])

    def work_lists(self, pieces: Iterable[Record], *, level: str = "h2", viewer: str | None = None,
                   composer: bool = True) -> list[Any]:  # fmt: skip
        """``pieces`` grouped by work. Pieces that are a whole work come first, in one plain list.

        ``viewer`` is the person whose page this is: their own name is left out and others are linked.
        """
        wanted = {p["id"] for p in pieces}
        singles: list[Any] = []
        sections: list[Any] = []
        for work in self.library.works:
            chosen = [p for p in work.pieces if p["id"] in wanted]
            if not chosen:
                continue
            if len(work.pieces) == 1 and chosen[0]["title"] == work.title:
                singles.append(self.item(chosen[0], *self.credits(chosen[0], viewer, composer)))
                continue
            sections += [
                h(level, work.title, id=work.anchor if work.composer.id == viewer or viewer is None else None),
                para(self.person_link(work.composer), " · ", count(len(chosen)), style=ABOUT_P)
                if composer and work.composer.id != viewer
                else None,
                h("ul", [self.item(p, *self.credits(p, viewer, False, work)) for p in chosen], style=PIECES),
            ]
        return [h("ul", singles, style=PIECES) if singles else None, *sections]

    def credits(self, piece: Record, viewer: str | None, composer: bool, work: Work | None = None) -> list[Any]:
        """The small print under a piece in a list: who (else) made it and what it trains."""
        library = self.library
        parts: list[list[Any]] = []
        if viewer is not None:
            roles = [library.label("roles", r).lower() for r in library.roles_of(viewer, piece) if r != "composer"]
            if roles:
                parts.append([f"As {' and '.join(roles)}"])
            others = [
                h("span", self.person_link(p), "" if r == "composer" else f" ({library.label('roles', r).lower()})")
                for p, r in library.authors(piece)
                if p.id != viewer
            ]
            if others:
                parts.append(["With ", *joined(others)])
        elif (work is None and composer) or (work is not None and len(library.authors(piece)) > 1):
            parts.append([library.byline(piece)])
        techniques = self.techniques_of(piece)
        if techniques:
            parts.append([techniques])
        return [node for i, part in enumerate(parts) for node in ([" · ", *part] if i else part)]

    def search_box(self, *children: Any, label: str) -> Any:
        return PieceSearch(*children, catalogue=self.url(CATALOGUE), year=self.year, label=label)


def where(piece: Record) -> str:
    """"The Virtuoso Pianist, no. 1" for a number in a work; nothing for a piece that is its own work."""
    number = plain_number(piece.get("number", ""))
    if piece["work"] == piece["title"]:
        return ""
    return f"{piece['work']}, no. {number}" if number else piece["work"]


def address(library: Library, piece: Record, suffix: str) -> str | None:
    """Where a piece's file is, from the site's root; ``None`` if there is none (see ``Library.file``)."""
    path = library.file(piece, suffix)
    return None if path is None else quote(f"{piece['path'].strip('/')}/{path.name}")


def pdf_addresses(library: Library, piece: Record) -> list[str]:
    return [found for suffix in (".pdf", "-optimized.pdf") if (found := address(library, piece, suffix))]


def catalogue(library: Library) -> list[dict[str, Any]]:
    """The table of ``catalogue.json``: one row per piece, every row with the same columns.

    It holds what a piece can be searched or filtered by. Where the piece comes from stays in its own
    ``metadata.json``. Addresses are relative to the site's root; a missing file's is ``None``.
    """
    rows = []
    for piece in library.ordered:
        rows.append(
            {
                "id": piece["id"],
                **{column: piece.get(column) for column in COLUMNS},
                "byline": library.byline(piece),
                "context": where(piece),
                "reviewed": bool(piece.get("transcription_reviewed_by")),
                "page": f"piece/{piece['id']}.html",
                "metadata": address(library, piece, ""),
                "ly": address(library, piece, ".ly"),
                "pdf": address(library, piece, ".pdf"),
                "search": library.search_text(piece),
            }
        )
    return rows


# -- home, lists and about -----------------------------------------------------------------------


class Home(SitePage):
    title = f"{NAME}: free public-domain sheet music (PDF and LilyPond)"
    description = "Free public-domain sheet music to print or edit: PDFs and LilyPond scores, transcribed from scans."
    current = "index.html"

    def mount(self):
        if self.app.seo:
            self.structured_data = structured("WebSite", name=NAME, url=self.app.seo.absolute("/"))

    def render(self):
        library = self.library
        intro = [
            h1("Find a piece"),
            para("Public-domain sheet music, transcribed from scans into editable LilyPond. Free for anyone."),
        ]
        if not library.pieces:
            return self.frame(*intro, para(h("strong", "No pieces are published yet.")))
        lists = [("Composers", "composers.html", len(library.composers()))]
        lists += [(f.heading, f"{f.name}.html", len(library.browse(f))) for f in FACETS]
        browse = [
            h2("Browse"),
            h(
                "ul",
                [h("li", self.link(text, path, style=TILE_LINK), " ", h("span", f"({n})", style=COUNT), style=TILE)
                 for text, path, n in lists],  # fmt: skip
                h("li", self.link("All pieces", "pieces.html", style=TILE_LINK), " ",
                  h("span", f"({len(library.pieces)})", style=COUNT), style=TILE),  # fmt: skip
                style=TILES,
            ),
        ]
        if len(library.works) <= 30:  # while the library is small, one tap to any work
            browse += [
                h2("Works"),
                h(
                    "ul",
                    [
                        h(
                            "li",
                            self.link(w.title, f"person/{w.composer.id}.html#{w.anchor}", style=PIECE_TITLE)
                            if len(w.pieces) > 1 or w.pieces[0]["title"] != w.title
                            else self.piece_link(w.pieces[0], style=PIECE_TITLE),
                            h("span", w.composer.label, " · ", count(len(w.pieces)), style=ABOUT),
                        )
                        for w in library.works
                    ],
                    style=PIECES,
                ),
            ]
        return self.frame(
            *intro,
            h("noscript", para("The search box needs JavaScript. The lists below work without it.")),
            self.search_box(*browse, label="Search by title, composer, form, instrument or technique"),
        )


class AllPieces(SitePage):
    title = titled("All pieces", OFFER)
    description = "Every piece in the library, by composer and work: free public-domain sheet music, PDF and LilyPond."
    current = "pieces.html"

    def render(self):
        library = self.library
        heading = h1("All pieces")
        crumbs = [("Home", "index.html"), ("All pieces", None)]
        if not library.pieces:
            return self.frame(heading, para("No pieces are published yet."), crumbs=crumbs)
        return self.frame(
            heading,
            para(count(len(library.pieces)), ", by composer and work."),
            self.search_box(*self.work_lists(library.ordered), label="Filter this list"),
            crumbs=crumbs,
        )


class Composers(SitePage):
    title = titled("Composers", OFFER)
    current = "composers.html"

    def mount(self):
        names = ", ".join(person.label for person in self.library.composers())
        self.description = f"Free public-domain sheet music by composer: {names}."

    def people(self, people: list[Person]) -> Any:
        items = []
        for person in people:
            years = f" ({person.years})" if person.years else ""
            number = count(len(self.library.pieces_by(person.id)))
            items.append(h("li", self.person_link(person, person.sort_name, style=PIECE_TITLE), years,
                           h("span", number, style=ABOUT)))  # fmt: skip
        return h("ul", items, style=PIECES)

    def render(self):
        composers, others = self.library.composers(), self.library.other_people()
        return self.frame(
            h1("Composers"),
            self.people(composers) if composers else para("Nothing here yet."),
            [h2("Editors, translators and others"), self.people(others)] if others else None,
            crumbs=[("Home", "index.html"), ("Composers", None)],
        )


class PersonPage(SitePage):
    person_id: str
    current = "composers.html"

    def mount(self):
        self.person = self.library.people[self.person_id]
        person, library = self.person, self.library
        self.title = titled(person.label, OFFER)
        works = "; ".join(dict.fromkeys(piece["work"] for piece in library.pieces_by(person.id)))
        by = "by" if person in library.composers() else "edited or translated by"
        self.description = f"Free public-domain sheet music {by} {person.label}, PDF and LilyPond: {works}."
        if self.app.seo:
            facts = {"birthDate": person.born, "deathDate": person.died, "sameAs": person.lc}
            known = {name: str(value) for name, value in facts.items() if value}
            self.structured_data = structured("Person", name=person.label, **known)

    def render(self):
        library, person = self.library, self.person
        pieces = library.pieces_by(person.id)
        facts = [person.years] if person.years else []
        return self.frame(
            h1(person.label),
            para(*facts) if facts else None,
            para(
                "Library of Congress name: ",
                h("a", person.name, href=person.lc) if person.lc else person.name,
                style=ABOUT_P,
            ),
            para(count(len(pieces)), "."),
            self.work_lists(pieces, viewer=person.id),
            crumbs=[("Home", "index.html"), ("Composers", "composers.html"), (person.label, None)],
        )


class FacetIndex(SitePage):
    facet: ClassVar[Facet]

    def mount(self):
        self.title = titled(self.facet.heading, OFFER)
        terms = ", ".join(self.library.heading_label(self.facet.name, t) for t in self.library.browse(self.facet))
        self.description = f"Free public-domain sheet music by {self.facet.one}: {terms}."

    def render(self):
        facet = self.facet
        terms = self.library.browse(facet)
        return self.frame(
            h1(facet.heading),
            h(
                "ul",
                [
                    h("li", self.term_link(facet.name, t, self.library.heading_label(facet.name, t),
                                           style=PIECE_TITLE),  # fmt: skip
                      f" ({len(pieces)})")
                    for t, pieces in terms.items()
                ],
                style=PIECES,
            )
            if terms
            else para("Nothing here yet."),
            crumbs=[("Home", "index.html"), (facet.heading, None)],
        )


class TermPage(SitePage):
    facet: ClassVar[Facet]
    term_id: str

    def mount(self):
        self.label = self.library.heading_label(self.facet.name, self.term_id)
        self.title = titled(self.label, OFFER)
        works = "; ".join(dict.fromkeys(p["work"] for p in self.library.browse(self.facet)[self.term_id]))
        self.description = f"{self.label}: free public-domain sheet music, PDF and LilyPond. {works}."

    def render(self):
        facet = self.facet
        term = self.library.term(facet.name, self.term_id)
        pieces = self.library.browse(facet)[self.term_id]
        about = [f"{term['from']}–{term['to']}. "] if term.get("from") and term.get("to") else []
        about += [term["note"]] if term.get("note") else []
        about += [" ", h("a", "More on Wikipedia", href=term["wikipedia"]), "."] if term.get("wikipedia") else []
        also = [a for a in term.get("alt", []) if a != self.label]
        return self.frame(
            h1(self.label),
            para(*about) if about else None,
            para("Also called: ", ", ".join(also), ".", style=ABOUT_P) if also else None,
            para(count(len(pieces)), "."),
            self.work_lists(pieces),
            crumbs=[("Home", "index.html"), (facet.heading, f"{facet.name}.html"), (self.label, None)],
        )


class About(SitePage):
    title = titled("About")
    description = "What the library is, what you may do with it and how to use the files."
    current = "about.html"

    def render(self):
        repository = self.app.repository  # type: ignore[union-attr]
        sources = joined([h("a", s["label"], href=s["url"]) for s in self.library.scan_sources()])
        cutoff = f"(in {self.year}: {self.year - 96} or earlier)"
        return self.frame(
            h1("About this library"),
            para("Kallimacheia holds public-domain sheet music, transcribed from scans into editable "
                   "LilyPond, so that no piece is lost to a scan that is hard to find or read."),  # fmt: skip
            h2("What you may do"),
            para("Anything! The transcriptions and the records about them are dedicated to the public domain "
                   "under ", h("a", "CC0 1.0", href=CC0), "."),  # fmt: skip
            h2("How to use the files"),
            h("ul",
              h("li", h("strong", "PDF: "), "print it or play from it. The facsimile follows the printed edition "
                "page by page. The optimized one sets the same music on A4 with even margins, without the "
                "publisher's notices."),
              h("li", h("strong", "LilyPond score (.ly): "), "open it in ",
                h("a", "Euterpes", href=EUTERPES), ", or compile it with ",
                h("a", "LilyPond", href=LILYPOND), "."),
              h("li", h("strong", "metadata.json: "), "information about the piece."),
              style=UL),  # fmt: skip
            h2("The rules"),
            h("ol",
              h("li", h("strong", "Public domain in the United States. "), "The edition transcribed was first published "
                f"96 or more years ago {cutoff}. An edition that names no year is taken only if the source of its "
                "scan marks it as public domain, and its page says so."),
              h("li", h("strong", "Public-domain scans. "), "Scans come only from sources that say they may be "
                "reused. Each piece links to its scan and records the file’s SHA-256; the scans are not stored "
                "here."),
              h("li", h("strong", "A warning where copyright lasts longer. "), "Some countries, such as Brazil and "
                "those of the EU, protect works until 70 years after the author’s death. Pieces still protected "
                "there say so."),
              style=OL),  # fmt: skip
            h2("Checking"),
            para("A transcription is meant to be compared with its scan by someone other than its transcriber. "
                   "Each piece’s page says whether that has happened."),  # fmt: skip
            h2("The name"),
            para("Kallimacheia means “Callimachus’s [library]”. Callimachus of Cyrene was a scholar at the Library of "
                   "Alexandria. He wrote the ", h("em", "Pinakes"), ", a catalogue of Greek "
                   "writers and their works."),  # fmt: skip
            [h2("How to submit a piece"),
             para("Pieces are added through ", h("a", "the source repository", href=repository), " on GitHub:"),
             h("ol",
               h("li", h("strong", "Find an edition that is free to use. "), "It must have been first published 96 or "
                 f"more years ago {cutoff}."),
               h("li", h("strong", "Find a scan of it. "), *(["Scans are accepted from ", *sources, "."] if sources else [])),
               h("li", h("strong", "Transcribe it from that scan "), "into LilyPond, with ",
                 h("a", "Euterpes", href=EUTERPES), "."),
               h("li", h("strong", "Describe it in a metadata.json: "), "the title, the composer, the edition and "
                 "where the scan is."),
               h("li", h("strong", "Open a pull request "), "with both files. A reviewer compares the score with the "
                 "scan before it is added."),
               style=OL),
             para(h("a", "The contributor’s guide", href=f"{repository}/blob/main/CONTRIBUTING.md"), " explains each "
               "step: where the files go, what to record and how to check them. What you submit is dedicated to the "
               "public domain under CC0 1.0."),
             h2("Corrections"),
             para("Found a mistake, or not sure whether an edition can be used? ",
               h("a", "Open an issue", href=f"{repository}/issues"), " and link to the piece or the scan.")]
            if repository else None,  # fmt: skip
            crumbs=[("Home", "index.html"), ("About", None)],
        )


class NotFound(SitePage):
    title = titled("Page not found")
    noindex = True

    def render(self):
        return self.frame(
            h1("Page not found"),
            para("There is no page at this address. ", self.link("Search the library", "index.html"), " or look "
              "through ", self.link("all pieces", "pieces.html"), "."),  # fmt: skip
        )


# -- one piece -----------------------------------------------------------------------------------


def file_size(path: Path) -> str:
    size = path.stat().st_size
    if size < 1024 * 1024:
        return f"{max(1, round(size / 1024))} KB"
    return f"{size / (1024 * 1024):.1f} MB"


def table(rows: Iterable[tuple[str, Any]]) -> Any:
    """A two-column table of the rows that have a value."""
    return h("table", h("tbody", [h("tr", h("th", name, scope="row", style=TH), h("td", value, style=TD))
                                  for name, value in rows if value]),  # fmt: skip
             style=TABLE)


class PiecePage(SitePage):
    piece_id: str

    def mount(self):
        library = self.library
        self.piece = piece = library.pieces[self.piece_id]
        name, byline = full_name(piece), library.byline(piece)
        has_pdf = bool(pdf_addresses(library, piece))
        self.title = titled(name, byline, OFFER if has_pdf else "free LilyPond score")
        instruments = ", ".join(dict.fromkeys(library.label("instruments", i).lower() for i in piece["instruments"]))
        details = ", ".join(piece[field] for field in ("tempo", "key") if piece.get(field))
        printed = f"as printed in {piece['source_published']}" if piece.get("source_published") else "as printed"
        files = f"PDF ({printed}, or A4) and LilyPond" if has_pdf else "LilyPond"
        self.description = " ".join(
            f"{part}."
            for part in (f"Free sheet music for {instruments}: {name}, by {byline}", details, f"{files} to download")
            if part
        )
        if self.app.seo:
            self.structured_data = self.sheet_music(name)

    def sheet_music(self, name: str) -> dict[str, Any]:
        """The page's piece and its PDFs, for search engines (https://schema.org/SheetMusic)."""
        library, piece, absolute = self.library, self.piece, self.app.seo.absolute
        people = [
            {"@type": "Person", "name": person.label, "url": absolute(f"person/{person.id}.html")}
            for person, _ in library.authors(piece)
        ]
        music = {"@type": "MusicComposition", "name": name, "composer": people}
        optional = {"alternateName": piece.get("original_title"), "musicalKey": piece.get("key")}
        return structured(
            "SheetMusic",
            name=name,
            author=people,
            description=self.description,
            url=absolute(f"piece/{self.piece_id}.html"),
            license=CC0,
            isAccessibleForFree=True,
            exampleOfWork=music | {field: value for field, value in optional.items() if value},
            encoding=[
                {"@type": "MediaObject", "contentUrl": absolute(pdf), "encodingFormat": "application/pdf"}
                for pdf in pdf_addresses(library, piece)
            ],
        )

    # -- parts -------------------------------------------------------------------------------------

    def heading(self) -> list[Any]:
        library, piece = self.library, self.piece
        people = []
        for person, role in library.authors(piece):
            extra = "" if role == "composer" else f" ({library.label('roles', role).lower()})"
            people.append(h("span", self.person_link(person), extra))
        return [h1(full_name(piece)), para("by ", *joined(people), style=BYLINE)]

    def neighbours(self, work: Work) -> Any:
        """Previous and next number of the same work."""
        if len(work.pieces) < 2:
            return None
        i = next(i for i, p in enumerate(work.pieces) if p["id"] == self.piece_id)

        def step(j: int, text: str) -> Any:
            if not 0 <= j < len(work.pieces):
                return None
            other = work.pieces[j]
            number = plain_number(other.get("number", ""))
            return self.link(f"{text}: no. {number}" if number else f"{text}: {other['title']}",
                             f"piece/{other['id']}.html", style=NEIGHBOUR_LINK)  # fmt: skip

        links = [step(i - 1, "Previous"), step(i + 1, "Next"),
                 self.link(f"All {len(work.pieces)}", f"person/{work.composer.id}.html#{work.anchor}",
                           style=NEIGHBOUR_LINK)]  # fmt: skip
        return h("nav", h("ul", [h("li", link) for link in links if link],
                          style=NEIGHBOURS_LIST), style=NEIGHBOURS,
                 aria_label="Other pieces of this work")  # fmt: skip

    def warning(self) -> Any:
        free = self.piece.get("life70_free_from")
        places = "countries where copyright lasts 70 years after the author’s death (Brazil, the EU and others)"
        if self.protected(self.piece):
            return para(h("strong", "Copyright warning: "), f"this piece is still protected in {places}. "
                        f"It is free there from 1 January {free}.", style=WARNING)  # fmt: skip
        if free is None:
            return para(f"Whether this piece is still protected in {places} is not known: the year somebody "
                        "who worked on it died is not recorded.", style=WARNING)  # fmt: skip
        return None

    def files(self) -> list[Any]:
        library, piece = self.library, self.piece
        base = piece["path"].strip("/")

        def download(suffix: str, text: str) -> Any:
            path = library.file(piece, suffix)
            if path is None:
                return None
            return self.link([h("span", text), " ", h("span", file_size(path), style=BUTTON_SIZE)],
                             f"{base}/{path.name}", download=path.name, style=BUTTON)  # fmt: skip

        pdfs = [
            download(".pdf", "Download the PDF (facsimile)"),
            download("-optimized.pdf", "Download the PDF (optimized)"),
        ]
        if library.is_from_a_book(piece):
            pdfs.reverse()
        if not any(pdfs):
            pdfs = ["No PDF is published yet."]
        items = [
            *pdfs,
            download(".ly", "Download the LilyPond score"),
            download(".zip", "Download all the files (zip)"),
        ]
        if library.file(piece, "") is not None:
            items.append(self.link("See the record (metadata.json)", f"{base}/metadata.json"))
        reviewed = piece.get("transcription_reviewed_by")
        return [
            h2("Files"),
            h("ul", [h("li", item, style=FILE_ITEM) for item in items if item], style=FILES),
            None
            if reviewed
            else para(h("strong", "Not yet reviewed: "), "nobody but its transcriber has compared this score "
                   "with the scan."),  # fmt: skip
            para("Free for anyone (", h("a", "CC0 1.0", href=CC0), "). Open the score in Euterpes or compile it "
              "with ", h("a", "LilyPond", href=LILYPOND), "."),  # fmt: skip
        ]

    def about_the_piece(self) -> list[Any]:
        library, piece = self.library, self.piece

        def terms(facet: str, ids: list[str]) -> list[Any]:
            tally: dict[str, int] = {}
            for term_id in ids:
                tally[term_id] = tally.get(term_id, 0) + 1
            return joined(
                [h("span", self.term_link(facet, t), f" × {n}" if n > 1 else "") for t, n in tally.items()]
            )

        meters = {"C": "common time (C)", "C|": "cut time (C with a line through it)"}
        key = piece.get("key", "").replace("-flat", " flat").replace("-sharp", " sharp")
        roles: dict[str, list[Any]] = {}
        for entry in piece["people"]:
            roles.setdefault(entry["role"], []).append(self.person_link(library.people[entry["id"]]))
        people = [(library.label("roles", role), joined(links)) for role, links in roles.items()]
        return [
            h2("About the piece"),
            table(
                [
                    *people,
                    ("Title as printed", piece.get("original_title")),
                    ("Catalogue number", piece.get("catalogue_number")),
                    ("Composed", piece.get("composed")),
                    ("Form", terms("forms", [piece["form"]])),
                    ("Work’s form", terms("forms", [piece["work_form"]]) if piece.get("work_form") else None),
                    ("Instruments", terms("instruments", piece["instruments"])),
                    ("Period", terms("periods", [piece["period"]]) if piece.get("period") else None),
                    ("Techniques", terms("techniques", piece.get("techniques") or [])),
                    ("Key", key),
                    ("Time", ", ".join(meters.get(t, t) for t in piece.get("time") or [])),
                    ("Tempo", piece.get("tempo")),
                    ("Tags", ", ".join(piece.get("tags") or [])),
                ]
            ),
        ]

    def provenance(self) -> list[Any]:
        library, piece = self.library, self.piece
        file_url = piece.get("scan_file_url")
        source = library.term("sources", str(piece["scan_source"]))
        return [
            h2("Where it comes from"),
            h3("The edition"),
            table(
                [
                    ("Title page", piece["source_edition"]),
                    ("Publisher", piece["source_publisher"]),
                    ("Place", piece.get("source_place")),
                    ("Published", str(piece.get("source_published") or piece["source_undated"])),
                    ("Plate number", piece.get("source_plate")),
                    ("Copyright line", piece.get("source_copyright_notice")),
                    ("Pages used", piece["source_pages"]),
                ]
            ),
            h3("The scan"),
            table(
                [
                    (
                        "Source",
                        h("a", library.label("sources", piece["scan_source"]),
                          href=library.term("sources", piece["scan_source"]).get("url", "#")),
                    ),  # fmt: skip
                    ("Where it is published", h("a", "The scan's page", href=piece["scan_url"])),
                    ("Direct file", h("a", "Download the scan", href=file_url) if file_url else None),
                    ("SHA-256", h("code", piece["scan_sha256"], style=CODE)),
                ]
            ),
            *(
                []
                if not source.get("rights")
                else [
                    h(
                        "p",
                        library.label("sources", piece["scan_source"]),
                        " says: ",
                        h("q", str(source["rights"])),
                        *(
                            [" (", h("a", "the terms", href=str(source["rights_url"])), ")"]
                            if source.get("rights_url")
                            else []
                        ),
                        ".",
                        style=ABOUT_P,
                    )
                ]
            ),
            h3("The transcription"),
            table(
                [
                    ("Transcribed by", ", ".join(piece["transcription_by"])),
                    ("Date", long_date(piece["transcription_date"])),
                    ("Reviewed by", ", ".join(piece.get("transcription_reviewed_by") or []) or "Not yet reviewed"),
                    ("LilyPond version", piece["transcription_lilypond"]),
                    ("Euterpes version", piece.get("transcription_euterpes")),
                ]
            ),
        ]

    def render(self):
        library, piece = self.library, self.piece
        work = library.work_of(piece)
        related = library.related(piece)
        composer = work.composer
        return self.frame(
            *self.heading(),
            self.neighbours(work),
            self.warning(),
            *self.files(),
            *self.about_the_piece(),
            *self.provenance(),
            [
                h2("Related pieces"),
                h("ul", [h("li", f"{said} ", self.piece_link(other, style=PIECE_TITLE),
                           h("span", library.byline(other), style=ABOUT))  # fmt: skip
                         for said, other in related], style=PIECES),
            ]
            if related
            else None,
            [h2("Notes"), para(piece["notes"])] if piece.get("notes") else None,
            self.neighbours(work),
            crumbs=[
                ("Home", "index.html"),
                ("Composers", "composers.html"),
                (composer.label, f"person/{composer.id}.html"),
                (piece["title"], None),
            ],
        )


# -- the apps ------------------------------------------------------------------------------------


def new_app(library: Library, *, repository: str | None = None, year: int | None = None) -> App:
    """An app with the settings every page needs and no pages yet."""
    app = App(
        title=NAME,
        lang="en-GB",
        theme=THEME,
        api_docs=False,
        debug=False,
        root_style=PAGE,
        favicon="/static/icon.svg",
    )
    app.static("/static", str(Path(__file__).resolve().parent / "static"))
    app.library = library  # type: ignore[attr-defined]
    app.repository = repository  # type: ignore[attr-defined]
    app.year = year or date.today().year  # type: ignore[attr-defined]
    return app


class LibrarySeo(Seo):
    """``robots.txt``, the tags for search engines and a ``sitemap.xml`` that lists the PDFs beside the pages."""

    async def urls(self) -> list[str]:
        library = self.app.library  # type: ignore[attr-defined]
        pdfs = [f"/{pdf}" for piece in library.ordered for pdf in pdf_addresses(library, piece)]
        return await super().urls() + pdfs


def site_app(library: Library, *, site_url: str | None = None, **options: Any) -> App:
    """Every page of the library. Search engines are told of them only at a public ``site_url``."""
    app = new_app(library, **options)
    if site_url:
        LibrarySeo(app, site_url=site_url, site_name=NAME)
    app.page("/")(Home)
    app.page("/pieces.html")(AllPieces)
    app.page("/composers.html")(Composers)
    app.page("/about.html")(About)
    # A parameter route is registered only when it has pages to write: the export reports an empty one.
    if library.people:
        app.page("/person/{person_id}.html", paths=[{"person_id": i} for i in library.people])(PersonPage)
    if library.pieces:
        app.page("/piece/{piece_id}.html", paths=[{"piece_id": i} for i in library.pieces])(PiecePage)
    for facet in FACETS:
        index = type(f"{facet.heading}Index", (FacetIndex,), {"facet": facet, "current": f"{facet.name}.html"})
        app.page(f"/{facet.name}.html")(index)
        terms = library.browse(facet)
        if terms:
            term = type(f"{facet.one.title()}Page", (TermPage,), {"facet": facet, "current": f"{facet.name}.html"})
            app.page(f"/{facet.one}/{{term_id}}.html", paths=[{"term_id": t} for t in terms])(term)
    return app


def not_found_app(library: Library, **options: Any) -> App:
    """Only ``404.html``. The host serves it at any depth, so its links start at the site's root."""
    app = new_app(library, **options)
    app.page("/404.html")(NotFound)
    return app
