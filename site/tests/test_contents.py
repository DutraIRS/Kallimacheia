"""The contents page of an edition: every row a link and a bookmark, and the pages numbered as printed."""

from __future__ import annotations

import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from contents import ContentsError, link_contents, page_names  # noqa: E402

SCORE = """% ===== page I (contents) =====
% ===== page II =====
% ===== page 1 =====
% ===== page 2 =====
"""
# left edge of the words, their height on the page, the words, and the page's name at the right
ROWS = [(60, 700, "Contents", ""), (60, 660, "Preface . . . . .", "II"), (60, 640, "Tone, held notes . .", "1")]
ROWS += [(80, 620, "Exercises . . . . 1-4", "2")]


def pdf_of(path: Path, pages: list[list[tuple[int, int, str, str]]]) -> Path:
    """A small PDF with these rows on its pages."""
    kids = " ".join(f"{4 + 2 * page} 0 R" for page in range(len(pages)))
    objects = [
        "<< /Type /Catalog /Pages 2 0 R >>",
        f"<< /Type /Pages /Count {len(pages)} /Kids [{kids}] >>",
        "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
    ]
    for page, shown in enumerate(pages):
        content = "".join(
            f"BT /F 10 Tf {left} {at} Td ({words}) Tj ET BT /F 10 Tf 400 {at} Td ({name}) Tj ET\n"
            for left, at, words, name in shown
        )
        objects.append(
            "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F 3 0 R >> >> "
            f"/Contents {5 + 2 * page} 0 R >>"
        )
        objects.append(f"<< /Length {len(content)} >>\nstream\n{content}endstream")
    text, places = "%PDF-1.4\n", []
    for number, body in enumerate(objects, 1):
        places.append(len(text))
        text += f"{number} 0 obj\n{body}\nendobj\n"
    start = len(text)
    text += f"xref\n0 {len(objects) + 1}\n0000000000 65535 f \n" + "".join(f"{at:010} 00000 n \n" for at in places)
    text += f"trailer\n<< /Size {len(objects) + 1} /Root 1 0 R >>\nstartxref\n{start}\n%%EOF\n"
    path.write_bytes(text.encode("latin-1"))
    return path


def pdf(path: Path, pages: int) -> Path:
    """A small PDF with the rows on its first page and nothing on the others."""
    return pdf_of(path, [ROWS, *([[]] * (pages - 1))])


class Names(unittest.TestCase):
    def test_the_score_names_its_pages_and_its_contents(self):
        self.assertEqual(page_names(SCORE), (["I", "II", "1", "2"], [0]))

    def test_a_score_without_a_contents_page_leaves_its_pdf_alone(self):
        self.assertEqual(link_contents(Path("no such file"), "% ===== page 1 =====\n"), 0)


@unittest.skipUnless(
    importlib.util.find_spec("pypdf") and importlib.util.find_spec("pypdfium2"), "needs pypdf and pypdfium2"
)
class Links(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.path = Path(temp.name) / "book.pdf"

    def test_every_row_is_a_link_and_a_bookmark(self):
        from pypdf import PdfReader

        self.assertEqual(link_contents(pdf(self.path, 4), SCORE), 3)
        read = PdfReader(self.path)
        self.assertEqual(read.page_labels, ["I", "II", "1", "2"])
        preface, tone, inside = read.outline
        self.assertEqual([preface.title, tone.title, inside[0].title], ["Preface", "Tone, held notes", "Exercises"])
        self.assertEqual([read.get_destination_page_number(mark) for mark in (preface, tone, inside[0])], [1, 2, 3])
        boxes = [link.get_object()["/Rect"] for link in read.pages[0]["/Annots"]]
        self.assertEqual(len(boxes), 3)
        for (left, at, *_), box in zip(ROWS[1:], boxes, strict=True):
            self.assertTrue(box[0] < left + 2 and box[2] > 400 and box[1] < at < box[3], box)

    def test_the_columns_of_a_row_stay_apart(self):
        from pypdf import PdfReader

        pdf_of(self.path, [[(60, 660, "7", ""), (75, 660, "Allegro . . . .", "1")], []])
        link_contents(self.path, "% ===== page II (contents) =====\n% ===== page 1 =====\n")
        self.assertEqual([mark.title for mark in PdfReader(self.path).outline], ["7 Allegro"])

    def test_many_books_can_be_linked_at_once(self):
        from concurrent.futures import ThreadPoolExecutor

        books = [pdf(self.path.with_name(f"{at}.pdf"), 4) for at in range(24)]
        with ThreadPoolExecutor(4) as workers:
            self.assertEqual(list(workers.map(lambda book: link_contents(book, SCORE), books)), [3] * 24)

    def test_a_page_too_many_or_a_page_without_rows_is_an_error(self):
        with self.assertRaisesRegex(ContentsError, "names 4 pages and its PDF has 3"):
            link_contents(pdf(self.path, 3), SCORE)
        with self.assertRaisesRegex(ContentsError, "no row"):
            link_contents(pdf(self.path, 2), "% ===== page 8 (contents) =====\n% ===== page 9 =====\n")


if __name__ == "__main__":
    unittest.main()
