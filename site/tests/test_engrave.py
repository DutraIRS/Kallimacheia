"""Tests of engrave.py, with a stand-in for Euterpes: CI runs the real one on the library itself."""

from __future__ import annotations

import contextlib
import importlib.util
import io
import json
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path

from test_contents import pdf_of
from test_site import HANON, Document, fixture, quietly

from engrave import EngraveError, engrave, pack_all

# "check" finds a problem in a score that says BROKEN; "export" writes an empty page.
STAND_IN = """
import shutil, sys
from pathlib import Path
command, score = sys.argv[1], Path(sys.argv[2])
if command == "check" and "BROKEN" in score.read_text(encoding="utf-8"):
    print(f"{score}:1:1: error: a made-up problem")
    sys.exit(1)
if command == "export":
    shutil.copyfile(Path(__file__).with_name("empty.pdf"), sys.argv[4])
"""

# "export" writes a real PDF: a page for each \\bookpart and one of music.
PAGES = f"""
import re, sys
from pathlib import Path
sys.path.insert(0, {str(Path(__file__).resolve().parent)!r})
from test_contents import pdf_of
if sys.argv[1] == "export":
    score = Path(sys.argv[2]).read_text(encoding="utf-8")
    parts = re.findall(r"(?m)^\\\\bookpart", re.sub(r"(?s)%\\{{.*?%\\}}", "", score))
    pdf_of(Path(sys.argv[4]), [[]] * (len(parts) + 1))
"""


@unittest.skipUnless(
    importlib.util.find_spec("pypdf") and importlib.util.find_spec("pypdfium2"), "needs pypdf and pypdfium2"
)
class Engraving(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name).resolve()
        self.data = fixture.write(self.root / "data")
        self.files = self.root / "files"
        stand_in = self.root / "stand_in.py"
        stand_in.write_text(STAND_IN, encoding="utf-8")
        pdf_of(self.root / "empty.pdf", [[]])
        self.command = [sys.executable, str(stand_in)]
        self.folder = "pieces/h/hanon-charles-louis/exercises/the-virtuoso-pianist"

    def engrave(self) -> int:
        with contextlib.redirect_stdout(io.StringIO()):
            return engrave(self.data, self.files, self.command, jobs=4)

    def test_every_piece_gets_a_pdf_and_a_zip_that_the_site_offers(self):
        self.assertEqual(self.engrave(), 22)
        self.assertEqual(len(list(self.files.rglob("*.pdf"))), 44)
        with zipfile.ZipFile(self.files / self.folder / "02" / f"{HANON}02.zip") as archive:
            self.assertEqual(sorted(archive.namelist()), [f"{HANON}02-optimized.pdf", f"{HANON}02.ly", f"{HANON}02.pdf", "metadata.json"])
        quietly(self.data, self.root / "site", files=self.files, year=2026)
        links = Document(self.root / "site" / "piece" / f"{HANON}02.html").links
        for name in (f"{HANON}02.pdf", f"{HANON}02.zip"):
            self.assertIn(f"../{self.folder}/02/{name}", links)

    def test_the_zips_can_be_made_again_from_the_pdfs(self):
        self.engrave()
        packed = self.files / self.folder / "02" / f"{HANON}02.zip"
        with zipfile.ZipFile(packed) as archive:
            before = {name: archive.read(name) for name in archive.namelist()}
        packed.unlink()
        self.assertEqual(pack_all(self.data, self.files), 22)
        with zipfile.ZipFile(packed) as archive:
            self.assertEqual({name: archive.read(name) for name in archive.namelist()}, before)
        (self.files / self.folder / "03" / f"{HANON}03.pdf").unlink()
        with self.assertRaisesRegex(EngraveError, f"{HANON}03"):
            pack_all(self.data, self.files)

    def test_a_score_with_a_problem_is_named_and_keeps_no_old_pdf(self):
        self.engrave()
        (self.data / self.folder / "02" / f"{HANON}02.ly").write_text("BROKEN\n", encoding="utf-8")
        with self.assertRaisesRegex(EngraveError, f"{HANON}02(.|\\n)*a made-up problem"):
            self.engrave()
        self.assertFalse((self.files / self.folder / "02" / f"{HANON}02.pdf").exists())
        self.assertFalse((self.files / self.folder / "02" / f"{HANON}02.zip").exists())
        self.assertTrue((self.files / self.folder / "03" / f"{HANON}03.pdf").is_file())  # the rest go on

    def test_the_pdfs_say_what_they_are_and_whose(self):
        from pypdf import PdfReader

        self.engrave()
        made = self.files / self.folder / "02" / f"{HANON}02"
        name = "The Virtuoso Pianist, Exercise No. 2"
        for kind, title in (("", f"{name} (facsimile)"), ("-optimized", name)):
            said = PdfReader(f"{made}{kind}.pdf").metadata
            self.assertEqual((said.title, said.author), (title, "Charles-Louis Hanon"))
        written = Path(f"{made}.pdf").stat().st_mtime_ns
        pack_all(self.data, self.files)
        self.assertEqual(Path(f"{made}.pdf").stat().st_mtime_ns, written)  # named already: not written again

    def test_a_book_is_bound_from_its_pieces_after_them(self):
        from pypdf import PdfReader

        (self.root / "stand_in.py").write_text(PAGES, encoding="utf-8")
        book = self.data / self.folder / "a-book"  # filed before the pieces it is made of
        book.mkdir()
        catalogue = json.loads((self.data / "catalogue.json").read_text(encoding="utf-8"))
        parts = [{"relation": "contains", "piece": f"{HANON}{part}"} for part in ("02", "03")]
        record = next(piece for piece in catalogue if piece["id"] == f"{HANON}02")
        record = record | {"id": f"{HANON}a-book", "path": f"{self.folder}/a-book", "related": parts}
        (self.data / "catalogue.json").write_text(json.dumps([record, *catalogue]), encoding="utf-8")
        (book / f"{HANON}a-book.ly").write_text('\\version "2.24.0"\n\\bookpart { }\n', encoding="utf-8")
        self.assertEqual(self.engrave(), 23)
        made = self.files / self.folder / "a-book" / f"{HANON}a-book"
        self.assertEqual([len(PdfReader(f"{made}{kind}.pdf").pages) for kind in ("", "-optimized")], [3, 3])
        with zipfile.ZipFile(f"{made}.zip") as archive:
            self.assertLessEqual({f"{HANON}a-book.ly", f"{HANON}02.ly", f"{HANON}03.ly"}, set(archive.namelist()))


if __name__ == "__main__":
    unittest.main()
