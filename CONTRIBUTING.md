# Adding a piece to Kallimacheia

Every piece must be public domain in the United States, transcribed from a public-domain scan, and
checked against that scan by someone other than its transcriber.

## Steps

1. **Find the edition.** It must have been first published 96 or more years ago (in 2026: 1930 or
   earlier); a later printing of it is fine if it adds no music or words of its own. If it names no
   year, the source of the scan must mark it as public domain; write what is known in
   `source.undated` and never guess a year. The scan must
   come from a source on the list in `vocabulary/sources.json` — the Internet Archive, the Library of
   Congress, IMSLP, Mutopia. A scan from anywhere else is refused until the source itself is verified
   and added to that list.
2. **Record the evidence** in `metadata.json`: the title page, publisher, place, year, plate number
   and copyright line, as printed, and the pages used.
3. **Record the scan:** the source it comes from (its id in `vocabulary/sources.json`), the page
   where it is published, and the SHA-256 of the exact file used
   (`certutil -hashfile file.pdf SHA256` on Windows, `sha256sum file.pdf` elsewhere).
4. **Transcribe it with Euterpes.**
5. **File it** under `library/`, as `<id>.ly` beside `metadata.json`.
6. **Check it:** `python -m unittest discover -s site/tests -v` builds the library and runs every
   rule the site applies.
7. **Engrave it:** `python site/engrave.py` writes each piece's PDF with Euterpes into `build/files/`.
   Compare it with the scan.
8. **Open a pull request.** A reviewer compares the score with the scan, bar by bar, and adds their
   name to `transcription.reviewed_by`.

By contributing you dedicate your work to the public domain under [CC0 1.0](LICENSE).

## Folders

    library/<initial>/<composer>/<form>/<work>/<number>/

- `<composer>`: the first composer's id in `vocabulary/people.json`, e.g. `beethoven-ludwig-van`.
  Names follow the Library of Congress name authority file
  ([id.loc.gov](https://id.loc.gov/authorities/names.html)): "Beethoven, Ludwig van, 1770-1827".
- `<initial>`: the first letter of that id.
- `<form>`: the plural of the form, in plain letters (`etudes`, `symphonies`). For a number taken from
  a method or a mixed collection, the folder uses `work_form` (`methods`, `collections`) and the
  number keeps its own `form`.
- `<work>`: the work's title in plain letters (`the-virtuoso-pianist`).
- `<number>`: the number within the work, zero-padded so that it sorts (`01`).

A piece by several composers is filed under the first one named in the source.

## The two editions

Each piece is published twice from its one score. The facsimile keeps everything the scan prints.
The optimized edition (`site/optimize.py`) sets the same music on A4 and leaves out what a book
prints for its own sale: price, publisher, edition, copyright and plate number. Plate numbers and
copyright lines go by themselves. For anything else, mark the score, each mark on a line alone:

    % facsimile only: begin
    \markup "Prix net: 20 fr."
    % facsimile only: end
    %{ optimized only:
    \markup "Table des matières"
    %}

LilyPond and Euterpes read the second kind as a comment. In a book with a contents page, name every
page of the optimized edition in a comment before it, `% ===== page 12 =====`, and the contents page
`% ===== page II (contents) =====`: each of its rows that ends in a page's name then becomes a link
and a bookmark in the PDF (`site/contents.py`).

End the line that prints a page's number with `% printed page number` in a piece cut from a book: the
optimized edition leaves that number out.

A book whose pieces are filed one by one has an entry of its own beside them. Its score holds the front
pages alone, each in a `\bookpart`, and its `related` names its pieces in order, as `contains`. The
facsimile lays the pieces of one printed page over each other, by their `source.pages`; the optimized
edition gives each piece its own page (`site/books.py`).

Two habits keep both engravers right. Euterpes 1.2 keeps bold and size in a page's head or foot only
inside a `\fill-line`, so write `\fill-line { \bold "17549" " " }`. A heading that LilyPond alone would
put too high or low is moved with `\translate #(cons 0 -6)`: LilyPond works that out, Euterpes passes
over it, while `#'(0 . -6)` moves it in both.

## metadata.json

| Field | Required | What it holds |
|---|---|---|
| `id` | yes | Plain letters, digits and hyphens, e.g. `hanon-the-virtuoso-pianist-01`; also the .ly file's name |
| `title` | yes | The title to show, in English |
| `original_title` | | The title as printed, if different |
| `work` | yes | The work it belongs to (for a single piece, its own title) |
| `work_form` | | The work's form, when it differs from the piece's (`method`, `collection`) |
| `number` | | Its number in the work, zero-padded: `01` |
| `catalogue_number` | | Opus or catalogue number: `Op. 10 No. 1`, `BWV 846` |
| `people` | yes | `{"id": …, "role": …}` for each person, composers first; ids from `vocabulary/people.json`, roles from `vocabulary/roles.json` |
| `composed` | | Year of composition: `1873`, `c. 1873` or `1870/1873` |
| `form` | yes | From `vocabulary/forms.json` |
| `instruments` | yes | From `vocabulary/instruments.json`; repeat an id for two of the same |
| `period` | | From `vocabulary/periods.json` |
| `techniques` | | From `vocabulary/techniques.json` |
| `key` | | `C major`, `F-sharp minor`, `B-flat major` |
| `time` | | Time signatures as printed: `["2/4"]`, `["C"]`, `["C\|"]` |
| `tempo` | | The tempo marking as printed |
| `source` | yes | Required: `edition`, `publisher`, `pages`, and either `published` (year) or `undated` (what is known, for an edition that names no year). Optional, as printed: `place`, `plate`, `copyright_notice` |
| `scan` | yes | Required: `source` (the id in `vocabulary/sources.json`), `url` (the page there where the scan is published), `sha256`. Optional: `file_url` (a direct link) |
| `transcription` | yes | Required: `by`, `date` (YYYY-MM-DD), `reviewed_by` (empty until reviewed), `lilypond` (the `\version` in the .ly). Optional: `euterpes` (the version used) |
| `related` | | Links to other pieces here: `{"relation": "arrangement-of" \| "based-on" \| "version-of" \| "contains", "piece": <id>}` |
| `tags` | | Free words for search |
| `notes` | | Anything else worth knowing |

Whether a piece is still protected in life + 70 countries is worked out from the death years in
`vocabulary/people.json`, so record `died` for everyone who wrote, arranged, edited or translated
something in the edition.

## What CI refuses

- an edition published after the cut-off year, or one with neither a year nor a note that it has none;
- a scan from a source that is not on the list in `vocabulary/sources.json`, or from a host that
  source does not run on;
- a term that isn't in `vocabulary/`, or a deprecated one;
- a piece without its `.ly`, or a listed piece whose `.ly` is missing;
- a record that does not match `schema/metadata.schema.json`, or that misses a required field;
- a score in which `euterpes-cli check` reports a problem, or that Euterpes cannot engrave.

## Vocabulary

`vocabulary/` holds the only accepted terms. Each term has an `id` that never changes, a `label`,
accepted variants (`alt`) and a `note` on what it covers and what it doesn't. It may have a
`wikipedia` link to read more. A new term comes with its note in the same pull request. Terms are
never renamed or deleted: a replaced term gets `"deprecated": "<id of its replacement>"`.
