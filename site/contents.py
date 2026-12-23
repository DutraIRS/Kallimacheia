"""Give a PDF with a contents page its links, bookmarks and page numbers.

The score names its pages in comments, one before each page: ``% ===== page IV =====``, and
``% ===== page II (contents) =====`` for a contents page. Every row of a contents page that ends in
the name of a page becomes a link to it, and a bookmark; a row set further in stands under the one
before it. The page numbers a reader's program shows are then the printed ones.
"""

from __future__ import annotations

import re
from dataclasses import dataclass
from itertools import pairwise
from pathlib import Path
from threading import Lock
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from pypdfium2 import PdfTextPage

_PAGE = re.compile(r"(?m)^% =+ page (\S+)( \(contents\))? =+$")
_LEADER = re.compile(r"\s*\.(?:\s*\.)+\s*")
_ROMAN = re.compile(r"(?i)(?=.)(x{0,3})(ix|iv|v?i{0,3})")
_COLUMN = 0.6
"""The least gap between a row's columns, in heights of the row: a word space is a third of one."""

_PDFIUM = Lock()
"""PDFium serves one thread at a time, and pieces are engraved side by side."""


class ContentsError(ValueError):
    pass


@dataclass(frozen=True)
class Row:
    """One entry of the contents page: its words, the page it names and where it stands."""

    title: str
    page: str
    left: float
    bottom: float
    right: float
    top: float


def page_names(text: str) -> tuple[list[str], list[int]]:
    """The printed name of every page of a score, and which of them are contents pages."""
    found = _PAGE.findall(text)
    return [name for name, _ in found], [at for at, (_, contents) in enumerate(found) if contents]


def rows(pdf: Path, page: int, names: list[str]) -> list[Row]:
    """The entries of a contents page, from top to bottom."""
    import pypdfium2

    with _PDFIUM:
        document = pypdfium2.PdfDocument(pdf)
        sheet = document[page]
        words = sheet.get_textpage()
        try:
            return _rows(words, names)
        finally:
            for opened in (words, sheet, document):
                opened.close()


def _rows(words: PdfTextPage, names: list[str]) -> list[Row]:
    boxes = [words.get_rect(at) for at in range(words.count_rects())]
    lines: list[list[tuple[float, float, float, float]]] = []  # the boxes of each row
    for box in sorted(boxes, key=lambda box: -box[3]):
        if lines and box[3] > min(other[1] for other in lines[-1]):  # beside the row before it, not under it
            lines[-1].append(box)
        else:
            lines.append([box])
    found = []
    for line in lines:
        line.sort()
        left, right = line[0][0], max(box[2] for box in line)
        bottom, top = min(box[1] for box in line), max(box[3] for box in line)
        gaps = [at for at in range(1, len(line)) if line[at][0] - line[at - 1][2] > _COLUMN * (top - bottom)]
        if not gaps:
            continue
        cuts = [left - 1, *((line[at - 1][2] + line[at][0]) / 2 for at in gaps), right + 1]
        *title, name = (
            words.get_text_bounded(start, bottom - 1, end, top + 1).strip() for start, end in pairwise(cuts)
        )
        if name in names:
            found.append(Row(" ".join(_LEADER.split(" ".join(title))[0].split()), name, left, bottom, right, top))
    return found


def _number(name: str) -> tuple[str, int] | None:
    """A page name as a PDF counts pages: its style and its number; None if it is neither."""
    if name.isdecimal():
        return "/D", int(name)
    if roman := _ROMAN.fullmatch(name):
        small = roman[2].lower()
        units = {"ix": 9, "iv": 4}.get(small, small.count("i") + 5 * small.count("v"))
        return ("/R" if name.isupper() else "/r"), 10 * len(roman[1]) + units
    return None


def link_contents(pdf: Path, text: str) -> int:
    """Link the contents pages of the PDF engraved from ``text``; returns how many links."""
    names, contents = page_names(text)
    if not contents:
        return 0
    from pypdf import PdfWriter
    from pypdf.annotations import Link
    from pypdf.generic import Fit

    writer = PdfWriter(clone_from=pdf)
    if len(writer.pages) != len(names):
        raise ContentsError(f"the score names {len(names)} pages and its PDF has {len(writer.pages)}")
    count = 0
    above: list[tuple[float, object]] = []  # the bookmarks the next one may stand under
    for page in contents:
        for row in rows(pdf, page, names):
            target = names.index(row.page)
            area = (row.left - 2, row.bottom - 2, row.right + 2, row.top + 2)
            writer.add_annotation(page, Link(rect=area, target_page_index=target, fit=Fit.fit()))
            while above and above[-1][0] >= row.left - 1:
                above.pop()
            mark = writer.add_outline_item(row.title, target, parent=above[-1][1] if above else None)
            above.append((row.left, mark))
            count += 1
    if not count:
        raise ContentsError("no row of the contents page names a page of the score")
    numbers = [_number(name) for name in names]
    start = 0
    for at in range(1, len(names) + 1):
        first = numbers[start]
        if at < len(names) and first and numbers[at] == (first[0], first[1] + at - start):
            continue
        if first:
            writer.set_page_label(start, at - 1, style=first[0], start=first[1])
        else:
            writer.set_page_label(start, at - 1, prefix=names[start])
        start = at
    writer.write(pdf)
    return count
