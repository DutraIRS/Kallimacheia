# Kallimacheia

Public-domain sheet music, transcribed from scans into editable LilyPond, so that no piece is lost to
a scan that is hard to find or hard to read.

**Search and download: https://kallimacheia.com/**

Each piece comes as a LilyPond score, a `metadata.json` that says where it comes from, and two PDFs
engraved by [Euterpes](https://github.com/DutraIRS/Euterpes): one that follows the print page by
page, and one laid out for A4. Anyone can play from a PDF, open the score in Euterpes, or compile it
with LilyPond.

The name means "Callimachus's [library]". Callimachus of Cyrene, a scholar at the Library of
Alexandria, wrote the *Pinakes*, a catalogue of Greek writers and their works.

## Rules

1. **Public domain in the United States.** The edition transcribed was first published 96 or more
   years ago: in 2026, in 1930 or earlier. The year moves on every 1 January. CI checks it. The copy
   scanned may be a later printing, if it adds no music or words of its own. An edition that names no
   year is taken only if the source of its scan marks it as public domain, and its page says so.
2. **Public-domain scans.** Scans come only from sources that say they may be reused.
   `metadata.json` links the scan and records its SHA-256; the scan itself is not stored here.
3. **A warning where copyright lasts longer.** Pieces still protected where copyright lasts 70 years
   after death (Brazil, the EU and others) say so in the catalogue.
4. **Free for anyone.** Everything here is dedicated to the public domain under [CC0 1.0](LICENSE).

Text in a score stays as printed, in whatever language it is. Anyone can translate it in the `.ly`
and engrave the piece again.

## Layout

    library/<initial>/<composer>/<form>/<work>/<number>/
        <id>.ly          the score
        metadata.json    where it comes from and what it is

For example, `library/h/hanon-charles-louis/methods/the-virtuoso-pianist/01/`. A piece by several
composers is filed under the first one named.

PDFs, and a zip of each piece's files, are built with `site/engrave.py` and never committed, so every
PDF is Euterpes' own export of the score beside it. [The workflow](.github/workflows/check.yml) names
the Euterpes commit; its PDF job is started by hand.

## Catalogue and vocabulary

- The catalogue: `catalogue.json` on the site, one row per piece, gathered from every `metadata.json`
  when the site is built. The browser loads it and searches it itself; see [site/README.md](site/README.md).
- `vocabulary/`: the only accepted terms for forms, instruments, periods, roles, techniques, scan
  sources and people. Each term has an id that never changes, accepted variant spellings and a note
  on what it covers and what it doesn't. People's names follow the Library of Congress. The sources
  on `vocabulary/sources.json` are the only ones a scan may come from.
- `schema/metadata.schema.json`: the fields of `metadata.json`.

## Tools

    python site/engrave.py                             # PDFs and zips, with Euterpes, into build/files/
    python site/build_site.py --files build/files      # the search website, into build/site/
    python -m unittest discover -s site/tests -v      # every rule; CI runs it

The site needs Python 3.11 or later and [Rational Web](https://pypi.org/project/rational/) 0.7;
everything else is standard-library Python. Engraving needs Euterpes' `euterpes-cli`.

## Status

Transcribed so far:

- Hanon, *The Virtuoso Pianist*, Parts 1 to 3: all 60 exercises (G. Schirmer, copyright 1900 and 1911)
- Wohlfahrt, *Sixty Studies for the Violin*, Op. 45: both books and each study (G. Schirmer, 1905)
- Taffanel and Gaubert, *Méthode complète de flûte*: Part 1, and Part 4, the 17 daily exercises (Leduc, 1923)
- Czerny, *Practical Method for Beginners on the Pianoforte*, Op. 599: complete, 100 exercises (G. Schirmer, 1893)
- Czerny, *30 Études de mécanisme*, Op. 849: the book and each of its 30 studies (Universal Edition, no year, about 1901)
- Ernesto Köhler, *35 Exercises for the Flute*, Op. 33: the three books and each exercise (Carl Fischer, 1905)
- Ernesto Köhler, *Schule der Geläufigkeit* (School of Velocity), Op. 77: the book, its 24 keys and 7 studies (Zimmermann, 1898)
- Schradieck, *The School of Violin Technics*, Book I: the book and each of its 20 numbers (G. Schirmer, 1899)
- Ševčík, *School of Violin Technics*, Op. 1, Book 1: the book and each of its 29 numbers (G. Schirmer, 1905)
- Vivaldi, *Flute Concerto in D major*, RV 428 (*Il gardellino*): full score, and each movement (Broude Brothers, no year)

The scores were transcribed with the help of AI, and no person has proofread them in full: expect some
errors, and please report them. The vocabularies are drafts until reviewed.

The PDFs are under [Releases](https://github.com/DutraIRS/Kallimacheia/releases). Known differences
from the print, all from the engraver: in Taffanel and Gaubert's duets the second flute's staff is
drawn as large as the first one's, and beams, slurs and fingerings may lie a little higher or lower.
The PDFs of Czerny, of Köhler, of Schradieck, of Ševčík, of Vivaldi and of Taffanel and
Gaubert's daily exercises were made with a newer Euterpes, with corrections that are not in its
repository yet, so the commit named in the workflow does not reproduce them.

To add a piece, see [CONTRIBUTING.md](CONTRIBUTING.md).
