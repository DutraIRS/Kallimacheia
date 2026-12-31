"""TEST DATA ONLY. Writes a made-up library for testing and previewing the site.

    python site/tests/fixture.py build/test-library

It is Hanon's exercises 1-20 as the catalogue might hold them, plus two invented pieces by invented
people that exercise the cross-links. None of it is checked: years, editions, hashes, techniques and
transcribers are placeholders. The folder gets a TEST-DATA file, and every page built from it says
that it is test data.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

HASH = "0123456789abcdef" * 4  # not the hash of anything


def term(term_id: str, label: str, plural: str | None = None, alt: tuple[str, ...] = (), **more: object) -> dict:
    out = {"id": term_id, "label": label, "alt": list(alt), "note": f"Test note on {label.lower()}.", **more}
    if plural:
        out["plural"] = plural
    return out


def person(person_id: str, name: str, label: str, born: int | None, died: int | None) -> dict:
    return {"id": person_id, "name": name, "label": label, "born": born, "died": died, "lc": None}


VOCABULARY = {
    "forms": [
        term("etude", "Étude", "Études", ("Etude", "Study")),
        term("exercise", "Exercise", "Exercises"),
        term("method", "Method", "Methods", ("Tutor",)),
    ],
    "instruments": [
        term("keyboard", "Keyboard"),
        term("piano", "Piano", alt=("Pianoforte",), broader="keyboard"),
        term("violin", "Violin", alt=("Fiddle",)),
    ],
    "periods": [
        term("early-20th-century", "Early 20th century", **{"from": 1900, "to": 1945}),
        term("romantic", "Romantic", wikipedia="https://example.org/romantic", **{"from": 1820, "to": 1910}),
    ],
    "roles": [term(r, r.capitalize()) for r in ("composer", "arranger", "editor", "translator")],
    "techniques": [
        term("finger-independence", "Finger independence"),
        term("trills", "Trills"),
        term("scales", "Scales"),
        term("arpeggios", "Arpeggios"),
        term("hand-crossing", "Hand crossing"),
    ],
    "sources": [
        {
            "id": "internet-archive",
            "label": "Internet Archive",
            "url": "https://archive.org/",
            "hosts": ["archive.org"],
            "rights": "Take only an item offered as a free download, not one to borrow.",
            "rights_url": "https://archive.org/about/terms",
        },
    ],
    "people": [
        person("hanon-charles-louis", "Hanon, Charles-Louis, 1819-1900", "Charles-Louis Hanon", 1819, 1900),
        person("baker-theodore", "Baker, Theodore, 1851-1934", "Theodore Baker", 1851, 1934),
        person("testperson-ada", "Testperson, Ada, 1900-1990", "Ada Testperson", 1900, 1990),
        person("exemplo-berta", "Exemplo, Berta, 1880-1950", "Berta Exemplo", 1880, 1950),
        person("placeholder-cesar", "Placeholder, César", "César Placeholder", None, None),
    ],
}


def record(piece_id: str, folder: str, **fields: object) -> dict:
    base = {
        "id": piece_id,
        "scan": {
            "source": "internet-archive",
            "url": "https://archive.org/details/test-scan",
            "file_url": "https://archive.org/download/test-scan/test-scan.pdf",
            "sha256": HASH,
        },
        "transcription": {
            "by": ["Test Transcriber"],
            "date": "2026-12-09",
            "reviewed_by": [],
            "lilypond": "2.24.0",
        },
        "path": folder,
    }
    return {**base, **fields}


def flat(piece: dict) -> dict:
    """The catalogue's record of a piece: ``source.edition`` becomes ``source_edition``, and so on."""
    out = {}
    for key, value in piece.items():
        if key in ("source", "scan", "transcription"):
            out.update({f"{key}_{name}": inner for name, inner in value.items()})
        else:
            out[key] = value
    return out


def records() -> list[dict]:
    """What catalogue.json holds: one flat record per piece, sorted by id."""
    return [flat(piece) for piece in pieces()]


def pieces() -> list[dict]:
    """Each piece shaped as its metadata.json, plus the catalogue's path and life70_free_from."""
    out = []
    techniques = [["finger-independence"], ["finger-independence", "trills"], ["scales"], ["arpeggios"]]
    for n in range(1, 21):
        number = f"{n:02d}"
        out.append(
            record(
                f"hanon-the-virtuoso-pianist-{number}",
                f"pieces/h/hanon-charles-louis/exercises/the-virtuoso-pianist/{number}",
                title=f"Exercise No. {n}",
                work="The Virtuoso Pianist",
                work_form="method",
                number=number,
                people=[
                    {"id": "hanon-charles-louis", "role": "composer"},
                    {"id": "baker-theodore", "role": "translator"},
                ],
                form="exercise",
                instruments=["piano"],
                period="romantic",
                techniques=techniques[(n - 1) % len(techniques)],
                key="C major",
                time=["2/4"],
                source={
                    "edition": "TEST DATA: Hanon, The Virtuoso Pianist",
                    "publisher": "G. Schirmer",
                    "place": "New York",
                    "published": 1928,
                    "pages": f"{n + 7}",
                },
                life70_free_from=2005,
            )
        )
    duet = {
        "source": {
            "edition": "TEST DATA: Zwei Etüden für zwei Prüferinnen / Donaudampfschifffahrtsgesellschaftskapitänin",
            "publisher": "Example Press",
            "published": 1925,
            "plate": "E.P. 1",
            "copyright_notice": "Copyright 1925 by Example Press",
            "pages": "1-4",
        },
        "work": "Étude for Two Testers",
        "form": "etude",
        "period": "early-20th-century",
    }
    out.append(
        record(
            "testperson-etude-for-two-testers",
            "pieces/t/testperson-ada/etudes/etude-for-two-testers",
            title="Étude for Two Testers",
            original_title="Etüde für zwei Prüferinnen",
            people=[
                {"id": "testperson-ada", "role": "composer"},
                {"id": "exemplo-berta", "role": "composer"},
            ],
            instruments=["piano", "piano"],
            techniques=["hand-crossing"],
            key="F-sharp minor",
            time=["C|"],
            tempo="Allegro",
            catalogue_number="Op. 1",
            composed="c. 1924",
            tags=["made-up", "duet"],
            notes="Invented for the tests.",
            life70_free_from=2061,
            **duet,
        )
    )
    # The two optional fields no other piece has, so that every field is exercised.
    out[-1]["transcription"] = {**out[-1]["transcription"], "euterpes": "0.0.0-test"}
    arrangement = record(
        "testperson-etude-for-two-testers-violins",
        "pieces/t/testperson-ada/etudes/etude-for-two-testers-for-violins",
        title="Étude for Two Testers, for violins",
        people=[
            {"id": "testperson-ada", "role": "composer"},
            {"id": "placeholder-cesar", "role": "arranger"},
        ],
        instruments=["violin", "violin"],
        related=[{"relation": "arrangement-of", "piece": "testperson-etude-for-two-testers"}],
        life70_free_from=None,
        **{**duet, "work": "Étude for Two Testers, for violins"},
    )
    arrangement["source"] = {k: v for k, v in duet["source"].items() if k not in ("published", "copyright_notice")}
    arrangement["source"]["undated"] = "TEST DATA: no year is printed"
    # The one optional scan field no other piece has: the arrangement names no direct file.
    arrangement["scan"] = {k: v for k, v in arrangement["scan"].items() if k != "file_url"}
    arrangement["transcription"] = {**arrangement["transcription"], "reviewed_by": ["Test Reviewer"]}
    out.append(arrangement)
    return sorted(out, key=lambda p: p["id"])


def write(root: Path) -> Path:
    root.mkdir(parents=True, exist_ok=True)
    (root / "TEST-DATA").write_text("Made-up data written by site/tests/fixture.py.\n", encoding="utf-8")
    originals = pieces()
    catalogue = [flat(piece) for piece in originals]
    (root / "catalogue.json").write_text(json.dumps(catalogue, ensure_ascii=False, indent=1), encoding="utf-8")
    (root / "vocabulary").mkdir(exist_ok=True)
    for facet, terms in VOCABULARY.items():
        data = {"facet": facet, "status": "test", "about": "TEST DATA", "terms": terms}
        (root / "vocabulary" / f"{facet}.json").write_text(json.dumps(data, ensure_ascii=False), encoding="utf-8")
    for piece in originals:
        folder = root / piece["path"]
        folder.mkdir(parents=True, exist_ok=True)
        (folder / f"{piece['id']}.ly").write_text('% TEST DATA\n\\version "2.24.0"\n{ c\'4 }\n', encoding="utf-8")
        metadata = {k: v for k, v in piece.items() if k not in ("path", "life70_free_from")}
        (folder / "metadata.json").write_text(json.dumps(metadata, ensure_ascii=False, indent=1), encoding="utf-8")
    # One piece has the files CI will build; the others show what a page says without them.
    first = root / catalogue[0]["path"]
    (first / f"{catalogue[0]['id']}.pdf").write_bytes(b"%PDF-1.4\n% TEST DATA, not a score\n")
    (first / f"{catalogue[0]['id']}.zip").write_bytes(b"PK\x05\x06" + bytes(18))
    return root


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    print(f"test data written to {write(Path(sys.argv[1]))}")
