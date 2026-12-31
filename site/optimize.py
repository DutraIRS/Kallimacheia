"""Derive the optimized edition of a facsimile ``.ly``.

The facsimile is the one source of the music. This moves its content onto A4 with even
margins and takes out the publisher's plate number and copyright lines. Every length is
scaled by one factor, so each line and page holds what it held in the scan and nothing that
belongs together is split.

What a book prints for its own sale (price, publisher, edition) stands in the score between
``% facsimile only: begin`` and ``% facsimile only: end`` and is left out here. What this
edition has instead, such as a contents page of its own, stands in a comment that opens with
``%{ optimized only:`` and closes with ``%}``, each on a line alone, and is read here only.
A piece cut from a book loses the number of the page it stood on: its line ends in
``% printed page number``.
"""

from __future__ import annotations

import argparse
import re
from itertools import count
from pathlib import Path

A4 = (210.0, 297.0)
LETTER = (215.9, 279.4)
SIDE, ENDS = 15.0, 12.0
"""The least room left at the sides, and at the top and bottom, in millimetres."""

TOP_TITLE, TOP_SYSTEM = 1.5, 6.0
"""How far below the top margin a piece printed lower on a page begins, in staff spaces: its title, or its music."""

UNDER_TITLE, OVER_TURN = 13.0, 3.0
"""Where the music begins under a heading, and what a page turn adds to the widest step between lines, in staff spaces."""

LAST_SYSTEM = 14.0
"""The least room the last system of a page needs, from its first staff's upper line, in staff spaces."""
FEW = 3
"""A page of a piano piece with fewer systems than this takes some from the other page."""

FULL = 0.96
"""How much of the full length a line has at the least that is meant to be a full one."""

BINDING = 5.0
"""LilyPond's binding-offset for A4, where a file sets none, in millimetres."""

_MM = re.compile(r"(-?\d+(?:\.\d+)?)\\mm")
_STAFF_SIZE = re.compile(r"(set-global-staff-size\s+)(\d+(?:\.\d+)?)")
_PAPER = re.compile(r'(set-default-paper-size\s+)"(\w+)"')
_SPACE = re.compile(r'(?m)^\\euterpes-space\s+"(\d+(?:\.\d+)?)"[ \t]*\n')
_Y_OFFSET = re.compile(r"(\(Y-offset \. )(-?\d+(?:\.\d+)?)")
_BREAK = re.compile(r"\\(?:pageBreak|break)\b")
_PLACE = re.compile(
    r"\\once\s+\\override\s+Score\.NonMusicalPaperColumn\.line-break-system-details\s*=\s*#'\(\(Y-offset \. -?[\d.]+\)\)"
)
_SKIP = re.compile(r"\\vspace\s+#(\d+(?:\.\d+)?)")
_SKIP_BLOCK = re.compile(r"(?m)^\\markup\s+\\vspace\s+#(\d+(?:\.\d+)?)[ \t]*\n")
_BARS = re.compile(r'(\\euterpes-bars\s+")([\d.\s]+)"(?:(\s*\\euterpes-places\s+")([\d.\s|]+)")?')
_DRIFT = re.compile(r"\(X-offset \. -?[\d.]+\)(?= \(Y-offset \. -?[\d.]+\) \(alignment-distances)")
"""Where a system begins, from the left margin."""
_FULL_SCORE = re.compile(_DRIFT.pattern + r" \(Y-offset \. -?[\d.]+\) \(alignment-distances \. \(-?[\d.]+ ")
"""The same in a score of more than two staves."""
_TITLE = re.compile(r"(top-markup-spacing\.basic-distance = #)(\d+(?:\.\d+)?)")
_HEADING = re.compile(r"(?m)^\s*title = (?!##f)")
_BASIC = re.compile(r"(system-system-spacing(?:\.basic-distance\s*=\s*|\s*=\s*#'\(\(basic-distance \. ))(\d+(?:\.\d+)?)")
_PLATE = re.compile(r'"(?:[A-Z]\.\s?[A-Z]\.\s?)?\d{4,6}(?:_\d{1,3})?"')
_HOUSE = re.compile(r'"[A-Z]\.(?:[A-Z]\.?)?"(?=(?:\s*\\(?:fontsize|hspace) #-?[\d.]+)*\s*"\d{4,6}")')  # before its number
_NOTICE = re.compile(r'"[^"]*(?:Copyright|Printed in)[^"]*"')

_FACSIMILE_ONLY = re.compile(r"(?ms)^[ \t]*% facsimile only: begin\n.*?^[ \t]*% facsimile only: end\n")
_OPTIMIZED_ONLY = re.compile(r"(?ms)^[ \t]*%\{ optimized only:\n(.*?)^[ \t]*%\}\n")
_PAGE_NUMBER = re.compile(r"(?m)^(.*?)[ \t]*% printed page number$")
_NUMBER = re.compile(r'"\d{1,3}"|\\fromproperty #\'page:page-number-string')
_ONLY_NUMBER = re.compile(
    r"(?m)^([ \t]*(?:odd|even)HeaderMarkup = \\markup )"
    r"(?=.*page-number-string)(?:[^\"\n%]|\"\")*% printed page number$"
)
"""A page header of the number alone."""
_BLANK = '\\column { " " }'
"""Stands where the number stood: Euterpes gives a row with no more than a space in it no height."""
_LEFT_OPEN = re.compile(r"(?m)^[ \t]*(?:% facsimile only:|%\{ optimized only:).*")


def _own_text(text: str) -> str:
    """The text with the facsimile's own passages out and the optimized edition's in."""
    text = _OPTIMIZED_ONLY.sub(lambda m: m[1], _FACSIMILE_ONLY.sub("", text))
    text = _ONLY_NUMBER.sub(r"\1\\null", text)
    text = _PAGE_NUMBER.sub(lambda m: _NUMBER.sub(lambda _: _BLANK, m[1]), text)
    if open_mark := _LEFT_OPEN.search(text):
        raise ValueError(f"this mark has no partner: {open_mark[0].strip()}")
    return text


def _setting(text: str, name: str) -> float | None:
    found = re.search(rf"(?<![\w-]){name}\s*=\s*(-?\d+(?:\.\d+)?)\\mm", text)
    return float(found[1]) if found else None


def _staff_space(text: str) -> float:
    """The distance between two staff lines, in millimetres."""
    size = _STAFF_SIZE.search(text)
    return (float(size[2]) if size else 20.0) / 4 * 25.4 / 72.27


def _factor(text: str) -> tuple[float, float, float]:
    """The scale that fits the file's music area on A4, and that area in millimetres."""
    paper = _PAPER.search(text)
    size = LETTER if paper and paper[2] == "letter" else A4
    width = _setting(text, "paper-width") or size[0]
    height = _setting(text, "paper-height") or size[1]
    sides = [_setting(text, f"{side}-margin") for side in ("inner", "outer")]
    if None in sides:
        sides = [_setting(text, f"{side}-margin") for side in ("left", "right")]
    left, right = (10.0 if side is None else side for side in sides)
    top = _setting(text, "top-margin")
    bottom = _setting(text, "bottom-margin")
    wide = width - left - right
    high = height - (5.0 if top is None else top) - (6.0 if bottom is None else bottom)
    return min((A4[0] - 2 * SIDE) / wide, (A4[1] - 2 * ENDS) / high), wide, high


def _binding(text: str) -> float:
    """What LilyPond adds to the inner margin of a two-sided file that does not say otherwise.

    Taken half from each side again, so that the music stands in the middle of the page.
    """
    if not re.search(r"(?<![\w-])two-sided\s*=\s*##t", text) or _setting(text, "binding-offset") is not None:
        return 0.0
    return BINDING


def _even_right(text: str, wide: float) -> str:
    """Let every full line of a piece reach the right margin.

    A scan's lines differ by a millimetre or two, and ``\\euterpes-bars`` keeps that in the
    facsimile. A line well short of the piece's longest is meant so and stays, and so does a
    piece whose lines all are short of the margin; a book is left as it is. In a score that says
    where its systems begin, the first one's indent counts as part of its length.
    """
    if not 1 <= len(re.findall(r"(?m)^\\score\b", text)) <= 2 or "\\bookpart" in text:
        return text
    space = _staff_space(text)
    room = wide / space
    first = _BARS.search(text)
    indent = (_setting(text, "indent") or 0.0) / space if _DRIFT.search(text) else 0.0
    longest = max((float(found[2].split()[-1]) for found in _BARS.finditer(text) if found[2].split()), default=room)
    full = min(longest, room) if longest >= FULL * room else room

    def stretch(found: re.Match[str]) -> str:
        places = [float(place) for place in found[2].split()]
        moved = indent if found.start() == first.start() else 0.0
        if not places or not FULL * full <= places[-1] + moved < room:
            return found[0]
        more = (room - moved) / places[-1]
        text = found[1] + " ".join(f"{place * more:.1f}" for place in places) + '"'
        if found[3]:  # the notes go along with their bar lines
            text += found[3] + re.sub(r"[\d.]+", lambda m: f"{float(m[0]) * more:.1f}", found[4]) + '"'
        return text

    return _BARS.sub(stretch, text)


def _flush_left(text: str) -> str:
    """Begin all the systems of a score at the left margin: how far each lies from it is the scan's drift."""
    return _DRIFT.sub("(X-offset . 0)", text)


def _drop_notices(text: str) -> str:
    """Empty the publisher's strings, leaving the markup around them as it stands."""
    return _NOTICE.sub('""', _PLATE.sub('""', _HOUSE.sub('""', text)))


def _keep_spacing(text: str) -> str:
    """Ask for the printed page's own distance between lines, once their places are gone."""
    places = [float(m[2]) for m in _Y_OFFSET.finditer(text)]
    steps = [b - a for a, b in zip(places, places[1:]) if b > a]
    if not steps:
        return text
    mean = sum(steps) / len(steps)
    return _BASIC.sub(lambda m: f"{m[1]}{min(float(m[2]), mean):.2f}", text)


def _to_the_top(text: str) -> str:
    """A piece printed lower on a shared page starts at the top of its own.

    The empty room above it goes, and so do its lines' fixed places and the printed page
    break, so what now fits on one page stays on one page. Only a piece of one score, or two
    (one with its bowings), is such a part of a page; a book is left as it is, and so is a full
    score, which says where each of its systems begins: its pages are its own.
    """
    scores = list(re.finditer(r"(?m)^\\score\b", text))
    if not 1 <= len(scores) <= 2 or "\\bookpart" in text or _FULL_SCORE.search(text):
        return text
    head = text[: scores[0].start()]
    if len(scores) == 1 and not _Y_OFFSET.search(head) and "(alignment-distances . " in text:
        return _systems_to_the_top(text)
    offset = _Y_OFFSET.search(head)
    bare = not re.search(r"(?m)^\\markup\b", head)
    room = [float(m[1]) for pattern in (_SPACE, _SKIP) for m in pattern.finditer(head)]
    margin = _setting(head, "top-margin") or 0.0
    if not (margin > 40 or max(room, default=0.0) >= 10 or (bare and offset and float(offset[2]) > 40)):
        return text
    places = [float(m[2]) for m in _Y_OFFSET.finditer(text)]
    lead = sum(float(m[1]) for m in _SPACE.finditer(head) if float(m[1]) >= 10)
    one_page = len(scores) == 1 and places == sorted(places) and margin <= 40
    if one_page and places and lead and places[0] > lead and not any(float(m[1]) >= 10 for m in _SKIP.finditer(head)):
        # moved up by exactly the room taken out, the lines keep their printed distances
        head = _SPACE.sub(lambda m: "" if float(m[1]) >= 10 else m[0], head)
        return _Y_OFFSET.sub(lambda m: f"{m[1]}{float(m[2]) - lead:.2f}", head + text[scores[0].start() :])
    text = _keep_spacing(text)
    head = text[: scores[0].start()]
    for pattern in (_SPACE, _SKIP_BLOCK, _SKIP):  # the whole block first: an emptied \markup would take in what follows
        head = pattern.sub(lambda m: "" if float(m[1]) >= 10 else m[0], head)
    head = re.sub(r"(top-margin\s*=\s*)\d{2,}(?:\.\d+)?\\mm", r"\g<1>6\\mm", head)
    text = _PLACE.sub("", head + text[scores[0].start() :])
    text = re.sub(r"(?m)^([ \t]+)\\pageBreak\b", r"\1\\break", text)  # in the music the line still ends there
    return re.sub(r"\\pageBreak\b", "", text)


def _systems_to_the_top(text: str) -> str:
    """The same for a piece on several staves, where the music itself says at what height each system stands.

    The first system goes to the top, below the title if there is one, and the others follow at
    their printed distances, also those that stood on the next page. Under a heading they leave it room.
    A piece too long for one page keeps its printed pages, but no page of two has only a system or two.
    """
    title = _TITLE.search(text)
    places = [float(m[2]) for m in _Y_OFFSET.finditer(text)]
    steps = [b - a for a, b in zip(places, places[1:]) if b > a]
    lead = 0.0
    if title and float(title[2]) >= 40:
        lead = float(title[2]) - TOP_TITLE
        text = _TITLE.sub(lambda m: f"{m[1]}{TOP_TITLE}", text)
    elif not title and places[0] > 2 * TOP_SYSTEM:
        lead = places[0] - TOP_SYSTEM
    if _HEADING.search(text):
        lead = min(lead, places[0] - UNDER_TITLE)
    moved = [places[0] - lead]
    turn = max(steps, default=25.0) + OVER_TURN
    for before, place in zip(places, places[1:]):
        moved.append(moved[-1] + (place - before if place > before else turn))
    _, _, high = _factor(text)
    joined = moved[-1] + LAST_SYSTEM <= high / _staff_space(text)
    if not joined:
        turned = next((at for at in range(1, len(places)) if places[at] < places[at - 1]), len(places))
        half, two_pages = (len(places) + 1) // 2, places[turned:] == sorted(places[turned:])
        one_each = len(places) - len(_BREAK.findall(text)) in (0, 1)  # the last system may end with one too
        if two_pages and one_each and 0 < min(turned, len(places) - turned) < FEW:
            moved[half:] = [place - moved[half] + places[turned] for place in moved[half:]]
            ends = count(1)
            text = _BREAK.sub(lambda _: "\\pageBreak" if next(ends) == half else "\\break", text)
        else:
            moved = [place - lead for place in places[:turned]] + places[turned:]
    heights = iter(moved)
    text = _Y_OFFSET.sub(lambda m: f"{m[1]}{next(heights):.2f}", text)
    return re.sub(r"\\pageBreak\b", r"\\break", text) if joined else text


def optimize(text: str) -> str:
    """The optimized edition of a facsimile's text."""
    text = _to_the_top(_own_text(text))
    scale, wide, high = _factor(text)
    side = (A4[0] - wide * scale) / 2
    end = (A4[1] - high * scale) / 2
    bound = _binding(text) / 2
    text = _drop_notices(_even_right(_flush_left(text), wide))
    text = _PAPER.sub(lambda m: f'{m[1]}"a4"', text)
    text = _MM.sub(lambda m: f"{float(m[1]) * scale:.2f}\\mm", text)
    page = {
        "paper-width": A4[0],
        "paper-height": A4[1],
        "inner-margin": side - bound,
        "outer-margin": side + bound,
        "left-margin": side,
        "right-margin": side,
        "top-margin": end,
        "bottom-margin": end,
    }
    for name, value in page.items():
        text = re.sub(
            rf"(?<![\w-])({name}\s*=\s*)-?\d+(?:\.\d+)?\\mm",
            lambda m, value=value: f"{m[1]}{value:.2f}\\mm",
            text,
        )
    if _STAFF_SIZE.search(text):
        return _STAFF_SIZE.sub(lambda m: f"{m[1]}{float(m[2]) * scale:.2f}", text)
    size = f"#(set-global-staff-size {20 * scale:.2f})\n"
    return re.sub(r"(?m)^(\\paper\b)", lambda m: size + m[1], text, count=1)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_text(optimize(args.source.read_text(encoding="utf-8")), encoding="utf-8")


if __name__ == "__main__":
    main()
