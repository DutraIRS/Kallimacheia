"""The optimized edition: A4, no publisher's numbers, and a part of a page moved to its top."""

from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from optimize import optimize  # noqa: E402

PLACE = "\\once \\override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . {}))\n"


def piece(*places: float, lead: str = "") -> str:
    lines = "".join(PLACE.format(at) + "c'1 | \\break\n" for at in places)
    return (
        '#(set-default-paper-size "letter")\n#(set-global-staff-size 20)\n'
        "\\paper {\n  left-margin = 10\\mm\n  right-margin = 10\\mm\n}\n"
        f"study = {{\n{lines}}}\n{lead}"
        '\\markup "Study"\n\\score { \\new Staff \\study }\n\\markup "17549"\n'
    )


def piano(*places: float) -> str:
    """A piece on two staves: its first staff says where each system stands."""
    return re.sub(
        r"study = \{\n(.*?)\}\n\\markup \"Study\"\n\\score .*?\n",
        lambda m: f"\\score {{ <<\n\\new Staff {{\n{m[1]}}}\n\\new Staff {{ c1 }} >> }}\n",
        piece(*places).replace("))\n", ") (alignment-distances . (9)))\n"),
        flags=re.DOTALL,
    )


def heights(text: str) -> list[float]:
    return [float(at) for at in re.findall(r"Y-offset \. (-?[\d.]+)", text)]


class OptimizeTest(unittest.TestCase):
    def test_letter_becomes_a4_without_the_plate_number(self):
        text = optimize(piece(10.0))
        self.assertIn('(set-default-paper-size "a4")', text)
        self.assertNotIn("17549", text)
        self.assertIn("left-margin = 15.00\\mm", text)

    def test_a_plate_number_goes_with_the_letters_before_it(self):
        imprint = '\\markup \\line { \\fontsize #-2 "A.L." \\fontsize #-2 "16588" }\n'
        text = optimize(piece(10.0) + imprint)
        self.assertNotIn("A.L.", text)
        self.assertNotIn("16588", text)
        for plate in ("A. L. 16588", "9088_15"):
            self.assertIn('\\bold ""', optimize(piece(10.0) + f'\\markup \\bold "{plate}"\n'))

    def test_a_piece_from_lower_on_a_page_moves_up_with_its_lines(self):
        text = optimize(piece(72.0, 84.0, lead='\\euterpes-space "70"\n'))
        self.assertNotIn("euterpes-space", text)
        self.assertIn("(Y-offset . 2.00)", text)
        self.assertIn("(Y-offset . 14.00)", text)

    def test_a_piece_over_two_printed_pages_loses_its_fixed_places(self):
        text = optimize(piece(100.0, 112.0, 4.0, lead='\\euterpes-space "90"\n'))
        self.assertNotIn("Y-offset", text)

    def test_a_piece_at_the_top_keeps_its_places(self):
        self.assertIn("(Y-offset . 10.0)", optimize(piece(10.0, 22.0)))

    def test_the_line_before_a_printed_page_break_still_ends_there(self):
        text = optimize(piece(100.0, 4.0, lead='\\euterpes-space "90"\n').replace("\\break", "\\pageBreak"))
        self.assertNotIn("pageBreak", text)

        over = piece(100.0, 4.0, lead='\\euterpes-space "90"\n').replace("c'1 | \\break", "c'1 |\n  \\pageBreak")
        self.assertEqual(optimize(over).count("\\break"), 2)

    def test_the_empty_room_above_a_piece_leaves_no_markup_behind(self):
        text = optimize(piece(80.0, 4.0, lead='\\markup \\vspace #20\n\\euterpes-space "6.2"\n'))
        self.assertNotRegex(text, r'\\markup\s+\\euterpes-space')

    def test_lines_a_little_short_reach_the_right_margin(self):
        bars = "".join(f'\\euterpes-bars "50 {end}"\n' for end in (110.5, 109.0, 60.0))
        text = optimize(piece(10.0).replace("study = {\n", "study = {\n" + bars))
        self.assertIn('"50.4 111.5"', text)
        self.assertIn('"51.1 111.5"', text)
        self.assertIn('"50 60.0"', text)

    def test_a_full_line_is_one_nearly_as_long_as_the_longest(self):
        def ends(*given: float) -> list[str]:
            bars = "".join(f'\\euterpes-bars "50 {end}"\n' for end in given)
            text = optimize(piece(10.0).replace("study = {\n", "study = {\n" + bars))
            return re.findall(r'euterpes-bars "\S+ (\S+)"', text)

        self.assertEqual(ends(108.5, 105.0, 60.0), ["111.5", "111.5", "60.0"])
        self.assertEqual(ends(105.0, 103.0), ["105.0", "103.0"])  # short on purpose, all of them

    def test_a_two_sided_book_stands_in_the_middle_of_its_pages(self):
        text = optimize("\\paper {\n  two-sided = ##t\n  inner-margin = 10\\mm\n  outer-margin = 10\\mm\n}\n")
        inner, outer = (float(re.search(rf"{side}-margin = ([\d.]+)", text)[1]) for side in ("inner", "outer"))
        self.assertAlmostEqual(inner + 5.0, outer, places=2)

        text = optimize("\\paper {\n  two-sided = ##t\n  binding-offset = 0\\mm\n  inner-margin = 10\\mm\n  outer-margin = 10\\mm\n}\n")
        inner, outer = (float(re.search(rf"{side}-margin = ([\d.]+)", text)[1]) for side in ("inner", "outer"))
        self.assertAlmostEqual(inner, outer, places=2)

    def test_what_is_for_one_edition_only_is_not_in_the_other(self):
        price = '% facsimile only: begin\n\\markup "Price: 20 fr."\n% facsimile only: end\n'
        contents = '%{ optimized only:\n\\markup "Contents"\n%}\n'
        text = optimize(piece(10.0) + price + contents)
        self.assertNotIn("Price", text)
        self.assertRegex(text, r'(?m)^\\markup "Contents"$')
        self.assertNotIn("only:", text)
        self.assertNotIn("%}", text)

    def test_the_number_of_the_page_a_piece_stood_on_goes(self):
        marks = '\\markup \\line { \\bold "18" "Nº 23." } % printed page number\n'
        header = "  oddHeaderMarkup = \\markup \\fromproperty #'page:page-number-string % printed page number\n"
        text = optimize(piece(10.0).replace("\\paper {\n", "\\paper {\n" + header) + marks + '\\markup "24"\n')
        self.assertIn('\\bold \\column { " " } "Nº 23." }', text)
        self.assertIn('oddHeaderMarkup = \\markup \\null\n', text)
        self.assertIn('\\markup "24"', text)

    def test_a_page_header_of_the_number_alone_goes_whole(self):
        header = (
            "  evenHeaderMarkup = \\markup \\fill-line { \\bold \\fromproperty #'page:page-number-string \"\" }"
            " % printed page number\n"
        )
        text = optimize(piece(10.0).replace("\\paper {\n", "\\paper {\n" + header))
        self.assertIn("evenHeaderMarkup = \\markup \\null\n", text)

    def test_piano_systems_from_lower_on_a_page_go_to_the_top(self):
        text = optimize(piano(87.0, 110.0, 133.5))
        self.assertEqual(heights(text), [6.0, 29.0, 52.5])

    def test_piano_systems_over_two_printed_pages_stand_a_little_wider_there(self):
        text = optimize(piano(120.0, 142.0, 1.0).replace("\\break", "\\pageBreak"))
        self.assertEqual(heights(text), [6.0, 28.0, 53.0])
        self.assertNotIn("pageBreak", text)

    def test_piano_systems_too_many_for_one_page_keep_their_pages(self):
        text = optimize(piano(40.0, 70.0, 100.0, 4.0, 60.0).replace("\\break", "\\pageBreak"))
        self.assertEqual(heights(text), [6.0, 36.0, 66.0, 4.0, 60.0])
        self.assertIn("\\pageBreak", text)

    def test_a_page_of_one_piano_system_takes_some_from_the_other(self):
        text = optimize(piano(110.0, 4.0, 30.0, 56.0, 82.0, 108.0).replace("\\break", "\\pageBreak", 1))
        self.assertEqual(heights(text), [6.0, 35.0, 61.0, 4.0, 30.0, 56.0])
        self.assertEqual(re.findall(r"\\(pageBreak|break)\b", text), ["break"] * 2 + ["pageBreak"] + ["break"] * 3)

    def test_piano_systems_at_the_top_stay(self):
        self.assertEqual(heights(optimize(piano(4.0, 28.0))), [4.0, 28.0])

    def test_a_title_in_the_middle_of_a_page_goes_to_the_top_with_its_systems(self):
        title = "  top-markup-spacing.basic-distance = #46.5\n"
        text = optimize(piano(55.0, 78.0).replace("\\paper {\n", "\\paper {\n" + title))
        self.assertIn("basic-distance = #1.5\n", text)
        self.assertEqual(heights(text), [10.0, 33.0])

    def test_piano_systems_leave_room_for_a_heading(self):
        heading = '\\header {\n  title = "Exercises"\n}\n'
        text = piano(9.0, 32.0)
        self.assertEqual(heights(optimize(heading + text)), [13.0, 36.0])

    def test_the_notes_go_along_with_a_stretched_line(self):
        line = "\\euterpes-bars \"55.0 110.0\" \\euterpes-places \"10 20 | 60 70\""
        text = optimize(piano(4.0).replace("c'1", line + " c'1"))
        bars = [float(at) for at in re.search(r'bars "([^"]*)"', text)[1].split()]
        places = [float(at) for at in re.search(r'places "([^"]*)"', text)[1].replace("|", "").split()]
        self.assertGreater(bars[-1], 110.0)
        self.assertAlmostEqual(places[2] / 60, bars[1] / 110, delta=0.002)

    def test_piano_systems_go_to_the_top_and_lose_the_scans_drift(self):
        text = optimize(piano(170.0, 200.0).replace("#'((Y-offset", "#'((X-offset . 1.5) (Y-offset"))
        self.assertEqual(heights(text), [6.0, 36.0])
        self.assertEqual(re.findall(r"X-offset \. (-?[\d.]+)", text), ["0", "0"])

    def test_a_full_score_keeps_its_pages_and_loses_the_scans_drift(self):
        line = '(Y-offset . 40.0) (alignment-distances . (7 9)))\n\\euterpes-bars "{}" \\euterpes-places "10 60"\n'
        text = optimize(
            piano(40.0, 40.0)
            .replace("\\break\nc'1", "\\pageBreak\nc'1")
            .replace("\\paper {\n", "\\paper {\n  indent = 17.57\\mm\n")
            .replace("(Y-offset . 40.0) (alignment-distances . (9)))\n", "(X-offset . 0.9) " + line.format("100"), 1)
            .replace("#'((Y-offset . 40.0) (alignment-distances . (9)))\n", "#'((X-offset . -1.2) " + line.format("109"), 1)
        )
        self.assertEqual(heights(text), [40.0, 40.0])
        self.assertEqual(re.findall(r"X-offset \. (-?[\d.]+)", text), ["0", "0"])
        first, second = (float(at) for at in re.findall(r'bars "([^"]*)"', text))
        self.assertAlmostEqual(second - first, 10.0, delta=0.2)  # the first begins after an indent of ten spaces

    def test_a_mark_without_its_partner_is_an_error(self):
        for mark in ("% facsimile only: begin", "% facsimile only: end", "%{ optimized only:"):
            with self.subTest(mark), self.assertRaisesRegex(ValueError, "no partner"):
                optimize(piece(10.0) + mark + "\n")


if __name__ == "__main__":
    unittest.main()
