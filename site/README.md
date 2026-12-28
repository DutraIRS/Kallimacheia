# The website

A static site made with [Rational Web](https://pypi.org/project/rational/) from the pieces of
`library/`, their `metadata.json` and `vocabulary/`. Python 3.11 or later and `rational` 0.7, the
version it was written and tested with.

All commands run from the repository root.

## Build and preview

    python site/build_site.py
    python -m http.server --bind 127.0.0.1 --directory build/site 8000

Then open http://127.0.0.1:8000. `build/site/` is emptied and rewritten each time. With no pieces
in `library/` yet, the site says that none are published. To look at it full, build the made-up
test library instead (every page is labelled as test data):

    python site/tests/fixture.py build/test-library
    python site/build_site.py --data build/test-library --out build/site-test
    python -m http.server --bind 127.0.0.1 --directory build/site-test 8000

## For publishing

    python site/engrave.py
    python site/build_site.py --files build/files

`engrave.py` writes each piece's PDF and zip with Euterpes' `euterpes-cli` (give its place with
`--euterpes` if it is not on the PATH). The PDFs' titles and the links of a contents page need `pypdf`
6.19 and `pypdfium2`.

[The workflow](../.github/workflows/site.yml) publishes the site at
https://kallimacheia.com/ with GitHub Pages: the pages from `main`, the scores and PDFs
from the zip of the latest release. It runs when the site changes. After publishing a release, start it
by hand.

- `--base-path`: the URL prefix of the site, if it is not at the root of its domain. Only `404.html`
  needs it; every other link is relative.
- `--files DIR`: where the built PDFs and zips are, as `DIR/<path>/<id>.pdf` and `<id>.zip`. By
  default they are looked for beside the score. A piece without them says that no PDF is published.
- `--site-url URL`: the published site's address. Adds what search engines read: `sitemap.xml` (every page
  and PDF), `robots.txt`, and each page's own address and description of its piece. Left out by default.
- `--repo-url URL`: adds a link to the source repository on the About page. Left out by default.

## Addresses

Everything has its own, so a visitor is only sent what they ask for.

| Address | What it is |
|---|---|
| `sitemap.xml`, `robots.txt` | every page and PDF, for search engines |
| `catalogue.json` | the table: one row per piece, with what it can be searched or filtered by and the addresses below |
| `piece/<id>.html` | one piece's page, written from its `metadata.json` when the site is built |
| `library/…/<id>.ly`, `.pdf`, `.zip`, `metadata.json` | that piece's files |

The table loads as it is elsewhere too: `pandas.read_json("…/catalogue.json")`.

## Tests

    python -m unittest discover -s site/tests -v

The browser tests need the `playwright` package and an installed Chrome or Edge, and are skipped
without them. Set `KALLIMACHEIA_SCREENSHOTS` to an existing folder to keep screenshots at phone and
desktop width.

## What is where

| File | What it does |
|---|---|
| `engrave.py` | each piece's PDF and zip, made with Euterpes |
| `build_site.py` | the command: load, export, write the catalogue, copy the pieces' files |
| `library.py` | reads the pieces and vocabularies; grouping, sorting, relations |
| `pages.py` | one class per page, plain HTML built with Rational's `h` |
| `search.py` | the search box, a Rational `ClientComponent` compiled to JavaScript |
| `styles.py` | the whole look, as a Rational theme and `Style` constants |
| `static/logo.svg`, `static/icon.svg` | the logo, a C clef that is also a K: for the header, and for the browser tab |
| `tests/` | `fixture.py` (test data), `test_site.py`, `test_browser.py`, `test_engrave.py` |

## Worth knowing

- Search runs in the browser, on `catalogue.json`: the home page and the all-pieces page load it once
  and search its rows. If it cannot be loaded, the box says so and the lists still
  work.
- A search cannot be bookmarked or linked: a client component cannot read the address's `?q=`.
- Inside a `ClientComponent`, give the element that holds `self.children` a `key=`. Without it, an
  element appearing or disappearing before it makes the browser replace it with an empty one.
