"""The look of the site, in Python.

Every element carries its ``Style``; Rational compiles the styles of a page into the page's
``<style>`` and the theme's tokens into ``_rational/theme.css``. There is no stylesheet of our
own: the same palette is kept, but as a Rational theme, so the body, the links and the focus
ring are styled by the framework and everything else by the constants here.

No web fonts or other outside requests.
"""

from __future__ import annotations

from rational import Style, Theme, h

# -- the theme: the classic palette as tokens ------------------------------------------------------

LIGHT = {
    "primary": "#6b1d24",  # wine: the links
    "primary_hover": "#451116",  # wine-dark
    "on_primary": "#fff8e8",
    "secondary": "#f5eedd",  # tint
    "secondary_hover": "#ece1c4",
    "on_secondary": "#26211b",  # ink
    "background": "#e9e1d0",  # desk
    "on_background": "#26211b",
    "surface": "#fffdf7",  # paper
    "surface_alt": "#fbf7ea",
    "on_surface": "#26211b",
    "border": "#ddd2bb",  # rule
    "muted": "#6a6156",  # faded
    "danger": "#8b0000",
    "danger_hover": "#451116",
    "on_danger": "#fff8e8",
    "danger_text": "#991b1b",
    "success": "#166534",
    "success_text": "#166534",
    "warning": "#d97706",
    "warning_text": "#92400e",
    "focus": "#d17a00",
    # the gold of the rules and the stave, used through var(--rw-color-gold)
    "gold": "#c9a55a",
    "gold_dark": "#bfae87",
}  # fmt: skip

THEME = Theme(
    name="kallimacheia",
    light=LIGHT,
    dark=LIGHT,  # the classic look in both colour schemes
    fonts={
        "body": '"Iowan Old Style", "Palatino Linotype", Palatino, "Book Antiqua", Georgia, serif',
        "heading": "inherit",
        "mono": 'Consolas, "Courier New", monospace',
    },
    font_size={"md": "1.075rem"},
)

INK = "var(--rw-color-on-background)"
FADED = "var(--rw-color-muted)"
WINE = "var(--rw-color-primary)"
WINE_DARK = "var(--rw-color-primary-hover)"
GOLD = "var(--rw-color-gold)"
PAPER = "var(--rw-color-surface)"
RULE = "var(--rw-color-border)"
TINT = "var(--rw-color-secondary)"

# -- headings, paragraphs and the plain lists ------------------------------------------------------


def _styled(tag: str, base: Style, children: tuple, attrs: dict) -> object:
    extra = attrs.pop("style", None)
    return h(tag, *children, style=base | extra, **attrs)


def h1(*children: object, **attrs: object) -> object:
    return _styled("h1", H1, children, attrs)


def h2(*children: object, **attrs: object) -> object:
    return _styled("h2", H2, children, attrs)


def h3(*children: object, **attrs: object) -> object:
    return _styled("h3", H3, children, attrs)


def para(*children: object, **attrs: object) -> object:
    return _styled("p", P, children, attrs)


def list_ul(*children: object, **attrs: object) -> object:
    return _styled("ul", UL, children, attrs)


def list_ol(*children: object, **attrs: object) -> object:
    return _styled("ol", OL, children, attrs)


HEAD_COLOR = WINE_DARK
_H_VIEW = {"mobile": Style(font_size="1.65rem")}  # the phone size of h1

H1 = Style(font_size="2rem", font_weight="normal", line_height=1.2, color=HEAD_COLOR,
           margin_top="0.5rem", margin_bottom="0.75rem", viewport=_H_VIEW)  # fmt: skip
H2 = Style(font_size="1.4rem", font_weight="normal", line_height=1.2, color=HEAD_COLOR,
           margin_top="2.25rem", margin_bottom="0.75rem", padding_bottom="0.25rem",
           border_bottom=f"2px solid {GOLD}")  # fmt: skip
H3 = Style(font_size="1.15rem", font_weight="normal", line_height=1.2, color=HEAD_COLOR,
           margin_top="1.5rem", margin_bottom="0.5rem", letter_spacing="0.04em",
           raw={"font-variant": "small-caps"})  # fmt: skip
PAGE = Style(overflow_y="scroll")  # always a scrollbar: a search that shortens the page must not move it sideways
P = Style(margin_y="0.6rem")
UL = Style(padding_left="1.4rem", margin_y="0.6rem")
OL = UL
CODE = Style(font_size="0.85em", raw={"font-family": 'Consolas, "Courier New", monospace'})

# -- the frame --------------------------------------------------------------------------------------

SKIP = Style(position="absolute", left="-999rem",
             focus=Style(position="static", display="block", text_align="center", background=PAPER))  # fmt: skip
TEST_DATA = Style(margin="0", padding_x="1rem", padding_y="0.35rem", text_align="center",
                  font_size="0.9rem", font_weight="bold", color="#3d2c00", background="#ffd75e")  # fmt: skip

MASTHEAD = Style(text_align="center", color="#f7efdc", padding_x="1rem", padding_top="1.4rem", padding_bottom="8px",
                 raw={"background": "linear-gradient(var(--rw-color-primary), var(--rw-color-primary-hover))"})
# The logo, a C clef that is also a K, beside the name and the line under it.
BRAND = Style(display="flex", align="center", justify="center", gap="1.2rem",
              viewport={"mobile": Style(gap="0.8rem")})
LOGO = Style(height="5rem", width="auto", viewport={"mobile": Style(height="3.8rem")})
# The five lines under the site's name. Each is a border, not a stripe of a gradient: a browser rounds
# every border to the same number of screen pixels, so no line comes out thinner than the others. They are as wide as
# the page below (SHEET).
STAVE = Style(display="flex", direction="column", justify="between", height="25px", max_width="52rem",
              margin_top="0.9rem", margin_x="auto", opacity=0.45)
STAVE_LINE = Style(border_top="1px solid var(--rw-color-gold)")
SITE_NAME = Style(font_size="2.6rem", line_height=1.1, letter_spacing="0.06em", margin="0",
                  viewport={"mobile": Style(font_size="2rem")})
SITE_NAME_LINK = Style(color="#fbf3df", text_decoration="none")
TAGLINE = Style(margin_top="0.2rem", color="#e2cf9f", raw={"font-style": "italic"})

MENU = Style(background=TINT, border_bottom="1px solid var(--rw-color-gold-dark)",
             shadow="0 1px 4px rgb(60 40 10 / 0.15)")
MENU_LIST = Style(display="flex", wrap=True, justify="center", list_style="none", max_width="62rem",
                  margin_y="0", margin_x="auto", padding="0",
                  viewport={"mobile": Style(display="grid", columns="repeat(3, 1fr)", text_align="center")})
# Below the text, the 3px underline makes up the rest of the space above it, so the text sits centred.
MENU_LINK = Style(display="block", padding_x="0.85rem", padding_top="0.65rem", padding_bottom="calc(0.65rem - 3px)",
                  color=INK, text_decoration="none",
                  border_bottom="3px solid transparent",
                  hover=Style(background="var(--rw-color-secondary-hover)", border_bottom=f"3px solid {GOLD}"),
                  viewport={"mobile": Style(padding_x="0.25rem", padding_top="0.65rem", font_size="0.98rem")})
MENU_LINK_HERE = MENU_LINK | Style(color=WINE, font_weight="bold", border_bottom=f"3px solid {WINE}")

SHEET = Style(max_width="52rem", margin_x="auto", margin_y="1.5rem", padding_x="2.5rem", padding_top="1.5rem",
              padding_bottom="2.5rem", background=PAPER, border="1px solid #cdbf9e",
              shadow="0 2px 14px rgb(70 50 20 / 0.14)",
              viewport={"mobile": Style(margin="0", padding_x="1rem", padding_top="0.75rem", padding_bottom="2rem",
                                        raw={"border-width": "0 0 1px"}, shadow="none")})
CRUMBS = Style(font_size="0.92rem", color=FADED)
CRUMBS_LIST = Style(display="flex", wrap=True, list_style="none", margin="0", padding="0")
SEPARATOR = Style(padding_x="0.5rem")

FOOTER = Style(text_align="center", font_size="0.9rem", color=FADED, padding_x="1rem", padding_bottom="2rem",
               viewport={"mobile": Style(padding_top="1rem")})

# -- lists of pieces ---------------------------------------------------------------------------------

PIECES = Style(list_style="none", padding="0", raw={"border-top": f"1px solid {RULE}"})
PIECE_ITEM = Style(padding_x="0.5rem", padding_y="0.6rem", border_bottom=f"1px solid {RULE}",
                   hover=Style(background=TINT))
PIECE_TITLE = Style(font_size="1.1rem")
ABOUT = Style(display="block", font_size="0.9rem", color=FADED)
ABOUT_P = ABOUT | Style(margin_top="-0.25rem")
FLAG = Style(display="block", font_size="0.9rem", color="#8b0000")
COUNT = Style(color=FADED, font_size="0.9rem",
              viewport={"mobile": Style(display="block", text_align="center")})

TILES = Style(display="grid", columns="repeat(auto-fill, minmax(10rem, 1fr))", gap="0.75rem",
              list_style="none", padding="0")
TILE = Style(padding_x="0.5rem", padding_y="1rem", text_align="center", background=TINT,
             border="1px solid var(--rw-color-gold-dark)", border_top=f"4px solid {WINE}", border_radius="3px",
             hover=Style(background="var(--rw-color-secondary-hover)"))
TILE_LINK = Style(display="block", font_size="1.15rem", text_decoration="none")

NEIGHBOURS = Style(margin_y="1.25rem")
NEIGHBOURS_LIST = Style(display="flex", wrap=True, gap="0.5rem", list_style="none", margin="0", padding="0")
NEIGHBOUR_LINK = Style(display="inline-block", padding_x="0.9rem", padding_y="0.4rem", background=TINT,
                       border="1px solid var(--rw-color-gold-dark)", border_radius="3px", text_decoration="none",
                       hover=Style(background="var(--rw-color-secondary-hover)"))

# -- a piece's page ----------------------------------------------------------------------------------

BYLINE = Style(font_size="1.2rem", margin_top="-0.4rem", raw={"font-style": "italic"})
WARNING = Style(background="#fdf0e6", border="1px solid #c98a6a", border_left="6px solid #8b0000",
                padding_x="0.9rem", padding_y="0.6rem")
FILES = Style(list_style="none", padding="0")
FILE_ITEM = Style(margin_y="0.6rem")
# Every download button is as wide as the next, with the file's size at its right end.
BUTTON = Style(display="flex", justify="between", align="baseline", gap="1rem", max_width="24rem",
               padding_x="1.1rem", padding_y="0.6rem",
               color="#fff8e8", raw={"background": "linear-gradient(#7d262e, var(--rw-color-primary-hover))"},
               border=f"1px solid {WINE_DARK}", border_radius="3px", text_decoration="none",
               shadow="0 1px 3px rgb(60 20 20 / 0.3)",
               hover=Style(color="#fff", background=WINE_DARK),
               viewport={"mobile": Style(max_width="none")})
BUTTON_SIZE = Style(font_size="0.9rem", color="#e2cf9f", raw={"white-space": "nowrap"})

TABLE = Style(width="100%", font_size="1rem", border=f"1px solid {RULE}", raw={"border-collapse": "collapse"})
TH = Style(width="11rem", font_weight="bold", background=TINT, text_align="left",
           border_bottom=f"1px solid {RULE}", padding_x="0.7rem", padding_y="0.45rem",
           raw={"vertical-align": "top"},
           viewport={"mobile": Style(display="block", width="auto", padding_bottom="0.15rem")})
TD = Style(text_align="left", border_bottom=f"1px solid {RULE}", padding_x="0.7rem", padding_y="0.45rem",
           raw={"vertical-align": "top", "overflow-wrap": "anywhere"},
           viewport={"mobile": Style(display="block", width="auto")})
