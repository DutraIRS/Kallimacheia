"""Search that runs in the browser: a Rational Web client component, compiled from this Python.

``fold`` is used on both sides (to index on the server and to read the query in the browser), so a
search for "etude" finds "Étude" and one for "f sharp" finds "F-sharp".

Only the subset of Python that Rational's compiler translates may be used in the functions here.
"""

from __future__ import annotations

from rational import ClientComponent, State, Style, h
from rational.client.browser import browser

# (what to replace, with what), applied to lower-cased text. Punctuation separates words.
REPLACEMENTS = [
    ("à", "a"), ("á", "a"), ("â", "a"), ("ã", "a"), ("ä", "a"), ("å", "a"), ("ą", "a"), ("ă", "a"),
    ("ç", "c"), ("ć", "c"), ("č", "c"), ("ď", "d"), ("đ", "d"),
    ("è", "e"), ("é", "e"), ("ê", "e"), ("ë", "e"), ("ę", "e"), ("ě", "e"),
    ("ì", "i"), ("í", "i"), ("î", "i"), ("ï", "i"), ("ł", "l"), ("ñ", "n"), ("ń", "n"), ("ň", "n"),
    ("ò", "o"), ("ó", "o"), ("ô", "o"), ("õ", "o"), ("ö", "o"), ("ø", "o"), ("ő", "o"),
    ("ř", "r"), ("ś", "s"), ("š", "s"), ("ş", "s"), ("ß", "ss"), ("ť", "t"), ("ţ", "t"),
    ("ù", "u"), ("ú", "u"), ("û", "u"), ("ü", "u"), ("ů", "u"), ("ű", "u"),
    ("ý", "y"), ("ÿ", "y"), ("ź", "z"), ("ż", "z"), ("ž", "z"),
    ("æ", "ae"), ("œ", "oe"), ("þ", "th"),
    # accents typed as separate characters
    ("̀", ""), ("́", ""), ("̂", ""), ("̃", ""), ("̈", ""), ("̧", ""),
    ("♯", " sharp "), ("♭", " flat "),
    ("-", " "), ("–", " "), (",", " "), (".", " "), (":", " "), (";", " "), ("(", " "), (")", " "),
    ("'", " "), ("’", " "), ('"', " "), ("/", " "), ("[", " "), ("]", " "),
]  # fmt: skip

SHOWN = 100  # results drawn at once; typing more words narrows them

# The look of the box, as constants the client compiler can carry into the browser.
RULE = "var(--rw-color-border)"
LABEL = Style(display="block", letter_spacing="0.04em", margin_top="1.25rem", raw={"font-variant": "small-caps"})
BOX = Style(width="100%", font_size="1.15rem", margin_top="0.25rem", padding_x="0.8rem", padding_y="0.65rem",
            color="var(--rw-color-on-background)", background="#fff", border="2px solid #a8946a",
            border_radius="3px", shadow="inset 0 1px 3px rgb(70 50 20 / 0.15)")
FOUND = Style(font_size="0.9rem", color="var(--rw-color-muted)", margin_top="0.35rem", margin_bottom="0.35rem")
RULED = Style(list_style="none", padding="0", raw={"border-top": f"1px solid {RULE}"})
ROW = Style(padding_x="0.5rem", padding_y="0.6rem", border_bottom=f"1px solid {RULE}",
            hover=Style(background="var(--rw-color-secondary)"))
TITLE = Style(font_size="1.1rem")
ABOUT = Style(display="block", font_size="0.9rem", color="var(--rw-color-muted)")
ROOT = Style(margin_bottom="1.25rem")  # room between the box and whatever follows it
REST = Style(margin_top="1.25rem")  # room between the bar and the lists it holds


def fold(text: str) -> str:
    """Lower case, without accents or punctuation, one space between words."""
    out = text.lower()
    for old, new in REPLACEMENTS:
        out = out.replace(old, new)
    return " ".join(out.split())


def matches(text: str, words: list) -> bool:
    """Whether every word starts some word of ``text`` (numbers and lone letters must be whole words)."""
    for word in words:
        whole = word.isdigit() or (len(word) == 1 and len(words) > 1)
        if (" " + word + (" " if whole else "")) not in text:
            return False
    return True


def about(piece: dict, year: int) -> str:
    """The small print under a result."""
    free = piece["life70_free_from"]
    warning = f"In copyright in some countries until {free}" if free and free > year else ""
    return " · ".join([part for part in [piece["context"], piece["byline"], warning] if part])


class PieceSearch(ClientComponent):
    """A search box. While it is empty its children show; while it is not, the results do.

    The browser loads the catalogue (``catalogue.json``: one row per piece) once, then searches its
    ``search`` column itself. The box is only on pages at the site's root, so a row's ``page`` address
    works as it is.
    """

    catalogue: str  # the address of catalogue.json
    year: int  # for the copyright note
    label: str = "Search"
    query = State("")
    pieces = State(None)  # the catalogue's rows, once loaded
    failed = State(False)

    async def hydrated(self) -> None:
        try:
            response = await browser.fetch(self.catalogue)
            if response.ok:
                self.pieces = await response.json()
            else:
                self.failed = True
        except Exception:
            self.failed = True

    def set_query(self, value: str) -> None:
        self.query = value

    def render(self):
        words = fold(self.query).split()
        message = ""
        results = None
        searching = len(words) > 0 and self.pieces is not None
        if self.failed:
            message = "Search is not working: the catalogue could not be loaded. Reload the page to try again."
        elif words and self.pieces is None:
            message = "Loading the catalogue…"
        elif searching:
            found = [piece for piece in self.pieces if matches(piece["search"], words)]
            if len(found) == 0:
                message = "Nothing found. Try fewer or shorter words."
            elif len(found) == 1:
                message = "1 piece found."
            elif len(found) > SHOWN:
                message = f"{len(found)} pieces found, showing the first {SHOWN}. Type more to narrow them."
            else:
                message = f"{len(found)} pieces found."
            results = h(
                "ul",
                [
                    h("li", h("a", piece["title"], href=piece["page"], style=TITLE),
                      h("span", about(piece, self.year), style=ABOUT), style=ROW)
                    for piece in found[:SHOWN]
                ],
                style=RULED,
            )
        return h(
            "div",
            h("label", self.label, for_="search", style=LABEL),
            h(
                "input",
                id="search",
                type="search",
                value=self.query,
                on_input=self.set_query,
                autocomplete="off",
                spellcheck="false",
                enterkeyhint="search",
                style=BOX,
            ),
            h("p", message, role="status", class_="found", style=FOUND),
            results,
            # The key matters: the browser matches unkeyed siblings by position, and would replace this
            # box with an empty one when the results above it come and go.
            h("div", self.children, hidden=searching, key="rest", style=REST),
            class_="search",  # a hook for the tests, which reach the box through it
            style=ROOT,
        )
