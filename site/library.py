"""Reads ``catalogue.json`` and ``vocabulary/`` and answers the questions the pages ask.

Nothing here knows about HTML. A missing or empty catalogue or vocabulary is a library with nothing
in it yet, not an error. A record that is present but unusable is an error that names the piece.
"""

from __future__ import annotations

import json
import re
from collections.abc import Iterable, Mapping
from dataclasses import dataclass
from datetime import date
from pathlib import Path, PurePosixPath
from typing import Any
from urllib.parse import urlparse

from search import fold

Record = Mapping[str, Any]

# Roles whose people are the music's authors, listed on the Composers page and in bylines.
MUSIC_ROLES = ("composer", "arranger", "completer")

# A file in the data folder that says it holds made-up data (tests/fixture.py writes it).
TEST_MARKER = "TEST-DATA"

RELATIONS = {  # relation: (said on the piece that records it, said on the piece it points to)
    "arrangement-of": ("Arrangement of", "Arranged as"),
    "based-on": ("Based on", "Used as the basis of"),
    "version-of": ("Another version of", "Another version"),
    "contains": ("Contains", "Part of"),  # a book and its pieces, in order; see books.py
}

_SLUG = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
_NAME_DATES = re.compile(r",\s*(?:(?:b\.|d\.|born|died|active|approximately)\s*)*\d{3,4}.*$")
# A catalogue record is flat: the fields of metadata.json's source, scan and transcription objects are
# keys of their own, prefixed with the object's name. These are the ones the schema requires
# (transcription_reviewed_by is required too, but empty until the piece is reviewed).
_REQUIRED = (
    "id", "title", "work", "people", "form", "instruments", "path",
    "source_edition", "source_publisher", "source_pages",
    "scan_source", "scan_url", "scan_sha256",
    "transcription_by", "transcription_date", "transcription_lilypond",
)  # fmt: skip


class LibraryError(ValueError):
    """The catalogue or a vocabulary cannot be used. The message says which file and why."""


@dataclass(frozen=True)
class Facet:
    """One way of browsing: ``/forms.html`` lists the terms, ``/form/<id>.html`` the pieces."""

    name: str  # the vocabulary file: "forms"
    one: str  # one term, in URLs and sentences: "form"
    heading: str  # "Forms"


FACETS = (
    Facet("forms", "form", "Forms"),
    Facet("instruments", "instrument", "Instruments"),
    Facet("periods", "period", "Periods"),
    Facet("techniques", "technique", "Techniques"),
)


def prettify(term_id: str) -> str:
    """A readable label for an id the vocabulary does not (yet) describe."""
    text = term_id.replace("-", " ")
    return text[:1].upper() + text[1:]


def natural(text: str) -> tuple[tuple[int, int, str], ...]:
    """Sort key under which "2" comes before "10" and accents do not matter."""
    parts = re.findall(r"\d+|\D+", fold(text))
    return tuple((0, int(p), "") if p.isdigit() else (1, 0, p) for p in parts)


def plain_number(number: str) -> str:
    """``01`` is zero-padded so that folders sort; people read it as ``1``."""
    return number.lstrip("0") or number


def full_name(piece: Record) -> str:
    """What to search for: the work, its catalogue number, the piece ("Sixty Studies for the Violin, Op. 45, No. 5")."""
    number = re.split(r",| No\.", piece.get("catalogue_number") or "")[0]  # the piece's own number is in its title
    title = piece["title"] if piece["title"] != piece["work"] else ""
    return ", ".join(part for part in (piece["work"], number, title) if part)


def long_date(value: str) -> str:
    """``2026-12-09`` as "9 December 2026"; anything else as it is."""
    try:
        day = date.fromisoformat(value)
    except ValueError:
        return value
    months = ("January", "February", "March", "April", "May", "June", "July", "August", "September",
              "October", "November", "December")  # fmt: skip
    return f"{day.day} {months[day.month - 1]} {day.year}"


@dataclass(frozen=True)
class Person:
    id: str
    name: str  # Library of Congress form: "Hanon, Charles-Louis, 1819-1900"
    label: str  # "Charles-Louis Hanon"
    born: int | None = None
    died: int | None = None
    lc: str | None = None

    @property
    def sort_name(self) -> str:
        """The surname-first name without its dates: "Hanon, Charles-Louis"."""
        return _NAME_DATES.sub("", self.name)

    @property
    def years(self) -> str:
        if self.born and self.died:
            return f"{self.born}–{self.died}"
        if self.born:
            return f"born {self.born}"
        if self.died:
            return f"died {self.died}"
        return ""


@dataclass(frozen=True)
class Work:
    """The pieces of one work by one (first-named) composer, in number order."""

    title: str
    composer: Person
    pieces: tuple[Record, ...]

    @property
    def anchor(self) -> str:
        return "work-" + (re.sub(r"[^a-z0-9]+", "-", fold(self.title)).strip("-") or "untitled")


class Library:
    def __init__(
        self,
        records: Iterable[Record],
        vocabulary: Mapping[str, list[Record]],
        *,
        root: Path,
        files: Path | None = None,
        is_test: bool = False,
    ) -> None:
        self.root = root  # where <path>/<id>.ly and metadata.json are
        self.files = files or root  # where <path>/<id>.pdf and .zip are, if built
        self.is_test = is_test
        self._terms: dict[str, dict[str, Record]] = {
            facet: {term["id"]: term for term in terms} for facet, terms in vocabulary.items()
        }
        self.pieces: dict[str, Record] = {}
        for record in records:
            _validate(record)
            record = {k: v for k, v in record.items() if v is not None}  # null means "not recorded"
            self._check_scan_source(record)
            if record["id"] in self.pieces:
                raise LibraryError(f"catalogue.json has the id {record['id']!r} twice")
            self.pieces[record["id"]] = record
        self.people: dict[str, Person] = {pid: self._person(pid) for pid in self._person_ids()}
        self.works: tuple[Work, ...] = self._works()
        self.ordered: tuple[Record, ...] = tuple(p for work in self.works for p in work.pieces)
        self.warnings: list[str] = []
        self._related = self._relations()

    # -- vocabulary --------------------------------------------------------------------------------

    def _check_scan_source(self, piece: Record) -> None:
        """A scan may only come from a source on the list, and from a host that source runs on."""
        known = self._terms.get("sources", {})
        source_id = piece.get("scan_source")
        if source_id not in known:
            raise LibraryError(
                f"catalogue.json, piece {piece.get('id', '?')!r}: scan source {source_id!r} is not on the list in "
                "vocabulary/sources.json; a scan from a new source starts with adding that source to the list"
            )
        for url in (piece["scan_url"], piece.get("scan_file_url")):
            if url is None:
                continue
            host = urlparse(str(url)).hostname or ""
            if host not in known[source_id].get("hosts", []):
                raise LibraryError(
                    f"catalogue.json, piece {piece.get('id', '?')!r}: {host!r} is not a host of {source_id!r}"
                )

    def resolve(self, facet: str, term_id: str) -> str:
        """A deprecated term stands for its replacement."""
        seen = set()
        while term_id not in seen:
            seen.add(term_id)
            replacement = self._terms.get(facet, {}).get(term_id, {}).get("deprecated")
            if not replacement:
                break
            term_id = replacement
        return term_id

    def scan_sources(self) -> list[Record]:
        """The only places a scan may come from."""
        return [term for term in self._terms.get("sources", {}).values() if not term.get("deprecated")]

    def term(self, facet: str, term_id: str) -> Record:
        return self._terms.get(facet, {}).get(term_id, {"id": term_id})

    def label(self, facet: str, term_id: str) -> str:
        term = self.term(facet, self.resolve(facet, term_id))
        return str(term.get("label") or prettify(term_id))

    def heading_label(self, facet: str, term_id: str) -> str:
        """The label of a browse list: forms are listed in the plural ("Études")."""
        term = self.term(facet, term_id)
        return str(term.get("plural") or term.get("label") or prettify(term_id))

    def with_broader(self, facet: str, term_id: str) -> list[str]:
        """The term and every term above it: a piano piece is also a keyboard piece."""
        out = [self.resolve(facet, term_id)]
        while True:
            parents = self.term(facet, out[-1]).get("broader")
            parent = parents[0] if isinstance(parents, list) and parents else parents
            if not isinstance(parent, str) or self.resolve(facet, parent) in out:
                return out
            out.append(self.resolve(facet, parent))

    def terms_of(self, facet: Facet, piece: Record) -> list[str]:
        """The terms under which ``piece`` is listed when browsing ``facet``."""
        if facet.name == "forms":
            own = [piece["form"], piece.get("work_form")]
        elif facet.name == "periods":
            own = [piece.get("period")]
        else:
            own = piece.get(facet.name) or []
        return list(dict.fromkeys(t for term in own if term for t in self.with_broader(facet.name, term)))

    def browse(self, facet: Facet) -> dict[str, list[Record]]:
        """Term id to its pieces, for the terms that have any, in the order to list them."""
        found: dict[str, list[Record]] = {}
        for piece in self.ordered:
            for term_id in self.terms_of(facet, piece):
                found.setdefault(term_id, []).append(piece)

        def order(term_id: str) -> tuple[Any, ...]:
            start = self.term(facet.name, term_id).get("from")  # periods run in time order
            return (
                start if isinstance(start, int) else 10**6,
                natural(self.heading_label(facet.name, term_id)),
            )

        return {term_id: found[term_id] for term_id in sorted(found, key=order)}

    # -- people and works --------------------------------------------------------------------------

    def _person_ids(self) -> list[str]:
        return list(dict.fromkeys(p["id"] for piece in self.pieces.values() for p in piece["people"]))

    def _person(self, person_id: str) -> Person:
        entry = self.term("people", person_id)
        if not _SLUG.match(person_id):
            raise LibraryError(f"{person_id!r} is not a usable person id")
        label = str(entry.get("label") or prettify(person_id))
        return Person(
            id=person_id,
            name=str(entry.get("name") or label),
            label=label,
            born=entry.get("born"),
            died=entry.get("died"),
            lc=entry.get("lc"),
        )

    def authors(self, piece: Record) -> list[tuple[Person, str]]:
        """(person, role id) for the people who made the music, in the order recorded."""
        music = [(self.people[p["id"]], p["role"]) for p in piece["people"] if p["role"] in MUSIC_ROLES]
        return music or [(self.people[p["id"]], p["role"]) for p in piece["people"][:1]]

    def byline(self, piece: Record) -> str:
        names = []
        for person, role in self.authors(piece):
            names.append(person.label if role == "composer" else f"{person.label} ({self.label('roles', role).lower()})")
        return " and ".join(names) if len(names) < 3 else ", ".join(names[:-1]) + " and " + names[-1]

    def pieces_by(self, person_id: str) -> list[Record]:
        return [p for p in self.ordered if any(x["id"] == person_id for x in p["people"])]

    def roles_of(self, person_id: str, piece: Record) -> list[str]:
        return [p["role"] for p in piece["people"] if p["id"] == person_id]

    def composers(self) -> list[Person]:
        music = {p["id"] for piece in self.pieces.values() for p in piece["people"] if p["role"] in MUSIC_ROLES}
        return self._by_name(self.people[i] for i in music)

    def other_people(self) -> list[Person]:
        music = {p.id for p in self.composers()}
        return self._by_name(p for p in self.people.values() if p.id not in music)

    @staticmethod
    def _by_name(people: Iterable[Person]) -> list[Person]:
        return sorted(people, key=lambda p: (natural(p.sort_name), p.id))

    def _works(self) -> tuple[Work, ...]:
        groups: dict[tuple[str, str], list[Record]] = {}
        for piece in self.pieces.values():
            groups.setdefault((self.authors(piece)[0][0].id, piece["work"]), []).append(piece)
        works = [
            Work(
                title,
                self.people[composer],
                tuple(sorted(pieces, key=lambda p: (natural(p.get("number", "")), natural(p["title"]), p["id"]))),
            )
            for (composer, title), pieces in groups.items()
        ]
        return tuple(sorted(works, key=lambda w: (natural(w.composer.sort_name), natural(w.title), w.composer.id)))

    def work_of(self, piece: Record) -> Work:
        return next(w for w in self.works if any(p["id"] == piece["id"] for p in w.pieces))

    # -- one piece ---------------------------------------------------------------------------------

    def _relations(self) -> dict[str, list[tuple[str, Record]]]:
        """Related pieces, shown from both ends."""
        out: dict[str, list[tuple[str, Record]]] = {}
        for piece in self.ordered:
            for link in piece.get("related") or []:
                other = self.pieces.get(link.get("piece"))
                if other is None or link.get("relation") not in RELATIONS:
                    self.warnings.append(f"{piece['id']}: related entry {link!r} points nowhere; left out")
                    continue
                here, there = RELATIONS[link["relation"]]
                out.setdefault(piece["id"], []).append((here, other))
                out.setdefault(other["id"], []).append((there, piece))
        return out

    def related(self, piece: Record) -> list[tuple[str, Record]]:
        return list({(said, other["id"]): (said, other) for said, other in self._related.get(piece["id"], [])}.values())

    def is_from_a_book(self, piece: Record) -> bool:
        """Whether a book here contains ``piece``: its facsimile then leaves the other pieces' places empty."""
        return any(said == RELATIONS["contains"][1] for said, _ in self._related.get(piece["id"], []))

    def file(self, piece: Record, suffix: str) -> Path | None:
        """``<path>/<id><suffix>`` if it exists: ``.ly``, ``metadata.json`` (suffix ""), ``.pdf``, ``-optimized.pdf``, ``.zip``."""
        name = "metadata.json" if suffix == "" else piece["id"] + suffix
        folder = self.files if suffix.endswith((".pdf", ".zip")) else self.root
        path = folder / piece["path"] / name
        return path if path.is_file() else None

    # -- search ------------------------------------------------------------------------------------

    def search_text(self, piece: Record) -> str:
        """Every word a musician might type for ``piece``, folded, with a space at each end."""
        words: list[str] = [piece["title"], piece["work"]]
        words += [str(piece.get(k, "")) for k in ("original_title", "catalogue_number", "key", "tempo")]
        number = piece.get("number", "")
        words += [number, plain_number(number)]
        for entry in piece["people"]:
            person = self.people[entry["id"]]
            words += [person.label, person.sort_name, *self.term("people", person.id).get("alt", [])]
        for facet in FACETS:
            for term_id in self.terms_of(facet, piece):
                term = self.term(facet.name, term_id)
                words += [self.label(facet.name, term_id), str(term.get("plural", "")), *term.get("alt", [])]
        words += piece.get("tags") or []
        words += [str(piece["source_publisher"]), str(piece.get("source_published") or "")]
        return " " + " ".join(dict.fromkeys(fold(" ".join(words)).split())) + " "


def _validate(record: Record) -> None:
    if not isinstance(record, Mapping):
        raise LibraryError("catalogue.json must be a list of objects, one per piece")
    name = record.get("id", "?")
    missing = [k for k in _REQUIRED if not record.get(k)]
    if missing:
        raise LibraryError(f"catalogue.json, piece {name!r}: missing {', '.join(missing)}")
    if bool(record.get("source_published")) == bool(record.get("source_undated")):
        raise LibraryError(f"catalogue.json, piece {name!r}: its edition needs a year, or a note that it has none")
    if not _SLUG.match(str(name)):
        raise LibraryError(f"catalogue.json: {name!r} is not a usable piece id")
    for key in ("transcription_by", "transcription_reviewed_by"):
        if not isinstance(record.get(key) or [], list):
            raise LibraryError(f"catalogue.json, piece {name!r}: {key} must be a list, as in metadata.json")
    if not all(isinstance(p, Mapping) and p.get("id") and p.get("role") for p in record["people"]):
        raise LibraryError(f"catalogue.json, piece {name!r}: each of people needs an id and a role")
    for key in ("instruments", "techniques"):
        if not isinstance(record.get(key) or [], list):
            raise LibraryError(f"catalogue.json, piece {name!r}: {key} must be a list")
    terms = [record["form"], record.get("work_form"), record.get("period")]
    terms += [*record["instruments"], *(record.get("techniques") or [])]
    for term in terms:
        if term and not _SLUG.match(str(term)):  # term ids become file names
            raise LibraryError(f"catalogue.json, piece {name!r}: {term!r} is not a vocabulary id")
    path = PurePosixPath(record["path"])
    if path.is_absolute() or ".." in path.parts or "\\" in record["path"] or ":" in record["path"]:
        raise LibraryError(f"catalogue.json, piece {name!r}: path must be a folder inside the repository")


def _read_json(path: Path, empty: Any) -> Any:
    if not path.is_file():
        return empty
    text = path.read_text(encoding="utf-8-sig").strip()
    if not text:
        return empty
    try:
        return json.loads(text)
    except json.JSONDecodeError as error:
        raise LibraryError(f"{path} is not valid JSON: {error}") from None


def _records_from_library(root: Path) -> list[Record]:
    """Every ``metadata.json`` under ``library/``, as a flat record of the catalogue.

    The folder's ``path`` and the copyright years come from where the piece sits and from the
    people's dates in ``vocabulary/people.json``; everything else the piece's own record says.
    """
    people = {
        term["id"]: term
        for term in (_read_json(root / "vocabulary" / "people.json", {}).get("terms") or [])
    }
    out = []
    for path in sorted((root / "library").rglob("metadata.json")):
        piece = _read_json(path, None)
        if not isinstance(piece, Mapping):
            continue
        record: dict[str, Any] = {}
        for key, value in piece.items():
            if key in ("source", "scan", "transcription") and isinstance(value, Mapping):
                record.update({f"{key}_{name}": inner for name, inner in value.items()})
            else:
                record[key] = value
        record["path"] = path.parent.relative_to(root).as_posix()
        died = [people[entry["id"]].get("died") for entry in piece.get("people", []) if entry.get("id") in people]
        if died and all(isinstance(year, int) for year in died):
            record["life70_free_from"] = max(died) + 71  # protected through death + 70, free the next year
        out.append(record)
    return out


def load(root: Path, files: Path | None = None) -> Library:
    """The library whose ``catalogue.json`` and ``vocabulary/`` are in ``root``."""
    root = Path(root)
    records = _read_json(root / "catalogue.json", [])
    if not isinstance(records, list):
        raise LibraryError("catalogue.json must be a list of objects, one per piece")
    if not records:  # no catalogue written: the pieces of library/ are the catalogue
        records = _records_from_library(root)
    vocabulary: dict[str, list[Record]] = {}
    for path in sorted((root / "vocabulary").glob("*.json")):
        data = _read_json(path, {})
        terms = data.get("terms", []) if isinstance(data, Mapping) else None
        if terms is None or not all(isinstance(t, Mapping) and t.get("id") for t in terms):
            raise LibraryError(f'{path}: expected {{"terms": [...]}} with an id on every term')
        vocabulary[path.stem] = terms
    return Library(
        records, vocabulary, root=root, files=Path(files) if files else None, is_test=(root / TEST_MARKER).is_file()
    )
