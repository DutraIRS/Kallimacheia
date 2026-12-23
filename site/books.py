"""Put a book together from the pieces it contains.

A book's own score holds its front pages alone: cover, title page, preface, and for the optimized
edition a contents page. Its ``metadata.json`` names its pieces, in order, as ``related`` entries of
the kind ``contains``. Each piece of a facsimile stands where the print has it on its page, so the
pieces of one printed page laid over each other are that page again. In the optimized edition every
piece starts a page of its own, and the pages are numbered from 1.
"""

from __future__ import annotations

import re
import tempfile
from collections.abc import Callable
from pathlib import Path
from typing import TYPE_CHECKING

from contents import page_names, rows

if TYPE_CHECKING:
    from pypdf import PdfWriter

_PAGE = re.compile(r"(?m)^\\bookpart\b")
_COMMENT = re.compile(r"(?s)%\{.*?%\}")
"""Among them the pages of the other edition (see ``optimize.py``)."""
_MUSIC = "\\score { \\new Staff { c'1 } \\layout { } }\n" * 2
"""What follows pages of words alone: Euterpes up to 1.2 prints none in a file without music."""

_NUMBER = '\\bookpart {{\n\\markup \\fill-line {{ "{}" }}\n}}\n'
_NUMBERS = """\\version "2.24.0"
#(set-global-staff-size 20)
\\paper {
  paper-width = 210\\mm
  paper-height = 297\\mm
  left-margin = 15\\mm
  right-margin = 15\\mm
  top-margin = 200\\mm
  bottom-margin = 0\\mm
  indent = 0\\mm
  ragged-bottom = ##t
  print-page-number = ##f
}
\\header { tagline = ##f }
"""
_FOOT = 84 * 72 / 25.4
"""How far the numbers are moved down to the foot of the page; there the music of ``_MUSIC`` has no room."""

Export = Callable[[str, Path], None]
"""Engraves a score's text into a PDF."""


class BookError(ValueError):
    pass


def contained(piece: dict) -> list[str]:
    """The ids of the pieces a book is made of; empty for any other piece."""
    return [link["piece"] for link in piece.get("related") or [] if link.get("relation") == "contains"]


def printed_pages(pages: str) -> range:
    """The pages a piece stands on in the print: ``6-7``."""
    first, _, last = pages.partition("-")
    return range(int(first), int(last or first) + 1)


def words_alone(text: str, pdf: Path, export: Export) -> int:
    """Engrave pages that hold no music, one to each ``\\bookpart``; returns how many."""
    from pypdf import PdfReader, PdfWriter

    count = len(_PAGE.findall(_COMMENT.sub("", text)))
    export(text + _MUSIC, pdf)
    pages = PdfReader(pdf).pages
    if len(pages) != count + 1:
        raise BookError(f"{count} pages of words were engraved as {len(pages) - 1}")
    writer = PdfWriter()
    for page in pages[:count]:
        writer.add_page(page)
    writer.write(pdf)
    return count


def _save(writer: PdfWriter, pdf: Path) -> None:
    """Write a bound book: laid over each other, pages are uncompressed and leave their first form behind."""
    for page in writer.pages:
        page.compress_content_streams()
        if not page.annotations:  # one empty list shared by all pages would give each the links of the contents
            page.pop("/Annots", None)
    writer.compress_identical_objects()
    writer.write(pdf)


def bind_facsimile(text: str, pieces: list[tuple[str, Path]], pdf: Path, export: Export) -> None:
    """The book as printed: its front pages, then every printed page with all that stands on it.

    ``pieces`` are the printed pages and the facsimile PDF of each.
    """
    from pypdf import PdfReader, PdfWriter

    words_alone(text, pdf, export)
    writer = PdfWriter(clone_from=pdf)
    bound: dict[int, object] = {}
    for where, facsimile in pieces:
        pages, printed = PdfReader(facsimile).pages, printed_pages(where)
        if len(pages) != len(printed):
            raise BookError(f"{facsimile.name} has {len(pages)} pages, the print {len(printed)} (pages {where})")
        for number, page in zip(printed, pages, strict=True):
            if number in bound:
                bound[number].merge_page(page)
            elif bound and number != max(bound) + 1:
                raise BookError(f"{facsimile.name} stands on page {number}, after page {max(bound)}")
            else:
                bound[number] = writer.add_page(page)
    _save(writer, pdf)


def bind_optimized(text: str, pieces: list[Path], pdf: Path, export: Export) -> str:
    """The book with every piece on pages of its own; returns ``text`` with those pages named too."""
    from pypdf import PdfReader, PdfWriter

    words_alone(text, pdf, export)
    writer = PdfWriter(clone_from=pdf)
    starts, count = [], 0
    for piece in pieces:
        starts.append(str(count + 1))
        for page in PdfReader(piece).pages:
            writer.add_page(page)
            count += 1
    with tempfile.TemporaryDirectory() as folder:
        numbers = Path(folder) / "numbers.pdf"
        words_alone(_NUMBERS + "".join(_NUMBER.format(at) for at in range(1, count + 1)), numbers, export)
        for page, number in zip(writer.pages[-count:], PdfReader(numbers).pages, strict=True):
            page.merge_translated_page(number, 0, -_FOOT)
        _save(writer, pdf)
    text += "".join(f"% ===== page {at} =====\n" for at in range(1, count + 1))
    names, contents = page_names(text)
    said = [row.page for page in contents for row in rows(pdf, page, names)]
    if contents and said[-len(starts) :] != starts:
        raise BookError(f"the contents page says {said[-len(starts):]}, the pieces begin on {starts}")
    return text
