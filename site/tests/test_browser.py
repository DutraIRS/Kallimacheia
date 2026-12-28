"""The built site in a real browser, served under a sub-path as GitHub Pages serves a project site.

Needs the playwright package and a Chrome or Edge already installed (nothing is downloaded);
without them these tests are skipped. Set KALLIMACHEIA_SCREENSHOTS to a folder to keep a
screenshot of each page at phone and desktop width.
"""

from __future__ import annotations

import functools
import os
import tempfile
import threading
import unittest
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

from test_site import DUET, HANON, fixture, quietly

try:
    from playwright.sync_api import sync_playwright
except ImportError:  # pragma: no cover - optional
    sync_playwright = None

PHONE = {"viewport": {"width": 360, "height": 740}, "is_mobile": True, "has_touch": True}
DESKTOP = {"viewport": {"width": 1280, "height": 860}}
PAGES = (
    "index.html", "composers.html", "forms.html", "instruments.html", "periods.html", "techniques.html",
    "pieces.html", "about.html", "person/hanon-charles-louis.html", "person/testperson-ada.html",
    "form/etude.html", f"piece/{HANON}01.html", f"piece/{DUET}.html",
)  # fmt: skip


class Pages(SimpleHTTPRequestHandler):
    """Like GitHub Pages: a missing address gets the project's 404.html."""

    def log_message(self, *args):
        pass

    def send_error(self, code, message=None, explain=None):
        page = Path(self.directory) / "Library" / "404.html"
        if code != 404 or not page.is_file():
            return super().send_error(code, message, explain)
        body = page.read_bytes()
        self.send_response(404)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


class Server(ThreadingHTTPServer):
    request_queue_size = 128  # with the usual 5, a busy machine refuses some of a page's files


def launch(playwright):
    for channel in ("chrome", "msedge", None):
        try:
            # Playwright turns the back/forward cache off and hides scrollbars; visitors have both.
            hidden = ["--disable-back-forward-cache", "--hide-scrollbars"]
            return playwright.chromium.launch(channel=channel, ignore_default_args=hidden)
        except Exception:  # noqa: S112 - not installed: try the next one
            continue
    return None


@unittest.skipIf(sync_playwright is None, "playwright is not installed")
class InABrowser(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        root = Path(cls.temp.name).resolve()
        data = fixture.write(root / "data")
        quietly(data, root / "web" / "Library", base_path="/Library", year=2026)
        cls.server = Server(("127.0.0.1", 0), functools.partial(Pages, directory=str(root / "web")))
        threading.Thread(target=cls.server.serve_forever, daemon=True).start()
        cls.root = f"http://127.0.0.1:{cls.server.server_port}/Library/"
        cls.playwright = sync_playwright().start()
        cls.browser = launch(cls.playwright)
        if cls.browser is None:
            cls.tearDownClass()
            raise unittest.SkipTest("no Chrome, Edge or Chromium to drive")

    @classmethod
    def tearDownClass(cls):
        if cls.browser is not None:
            cls.browser.close()
            cls.browser = None
        cls.playwright.stop()
        cls.server.shutdown()
        cls.server.server_close()
        cls.temp.cleanup()

    def open(self, path: str, **context):
        context = self.browser.new_context(**(context or PHONE))
        self.addCleanup(context.close)
        page = context.new_page()
        self.errors: list[str] = []
        page.on("pageerror", lambda error: self.errors.append(str(error)))
        page.on("console", lambda m: self.errors.append(m.text) if m.type == "error" else None)
        page.on("requestfailed", lambda request: self.errors.append(request.url))
        page.on("response", lambda r: self.errors.append(r.url) if r.status >= 400 else None)
        page.goto(self.root + path)
        page.wait_for_load_state("load")
        return page

    def search(self, page, query: str) -> list[str]:
        box = page.locator("#search")
        box.fill("")
        box.press_sequentially(query, delay=20)
        page.wait_for_function("!['', 'Loading the catalogue…'].includes(document.querySelector('.found').textContent)")
        page.wait_for_timeout(400)  # input is debounced
        return page.locator(".search > ul a").all_inner_texts()

    def test_no_page_scrolls_sideways_and_nothing_fails_to_load(self):
        shots = os.environ.get("KALLIMACHEIA_SCREENSHOTS")
        for device, settings in (("phone", PHONE), ("desktop", DESKTOP)):
            for path in PAGES:
                with self.subTest(device=device, path=path):
                    page = self.open(path, **settings)
                    width = settings["viewport"]["width"]
                    self.assertLessEqual(page.evaluate("document.documentElement.scrollWidth"), width)
                    self.assertEqual(self.errors, [])
                    if shots:
                        name = f"{device}-{path.replace('/', '-').removesuffix('.html')}.png"
                        page.screenshot(path=str(Path(shots) / name), full_page=True)
                    page.context.close()

    def test_search_as_you_type(self):
        page = self.open("index.html")
        self.assertEqual(self.search(page, "etude"), ["Étude for Two Testers", "Étude for Two Testers, for violins"])
        self.assertFalse(page.get_by_role("heading", name="Browse").is_visible())
        self.assertEqual(self.search(page, "hanon 5"), ["Exercise No. 5"])
        self.assertEqual(self.search(page, "fiddle"), ["Étude for Two Testers, for violins"])
        self.assertEqual(self.search(page, "zzz"), [])
        for _ in range(2):  # clearing the box brings the lists back, whole, every time
            page.locator("#search").fill("")
            page.get_by_role("heading", name="Browse").wait_for()
            self.assertTrue(page.get_by_role("link", name="The Virtuoso Pianist").is_visible())
            self.search(page, "etude")
        self.assertEqual(self.errors, [])

    def test_a_result_opens_its_piece_and_back_returns_to_the_search(self):
        page = self.open("index.html")
        self.search(page, "hanon 5")
        page.get_by_role("link", name="Exercise No. 5").click()
        page.wait_for_url(f"**/piece/{HANON}05.html")
        page.get_by_role("link", name="Next: no. 6").first.click()
        page.wait_for_url(f"**/piece/{HANON}06.html")
        # "commit": a page restored from the back/forward cache fires no load event.
        page.go_back(wait_until="commit")
        page.wait_for_url(f"**/piece/{HANON}05.html", wait_until="commit")
        page.go_back(wait_until="commit")
        page.wait_for_url("**/index.html", wait_until="commit")
        page.locator(".search > ul a").wait_for()
        self.assertEqual(page.locator("#search").input_value(), "hanon 5")
        self.assertEqual(page.locator(".search > ul a").all_inner_texts(), ["Exercise No. 5"])

    def test_filtering_the_list_of_all_pieces(self):
        page = self.open("pieces.html")
        self.assertTrue(page.get_by_role("heading", name="The Virtuoso Pianist").is_visible())
        self.assertEqual(len(self.search(page, "trills")), 5)
        self.assertFalse(page.get_by_role("heading", name="The Virtuoso Pianist").is_visible())

    def test_the_catalogue_is_loaded_once_and_a_piece_page_does_not_need_it(self):
        page = self.open("index.html")
        asked: list[str] = []
        page.on("request", lambda request: asked.append(request.url.removeprefix(self.root)))
        page.reload()
        for query in ("etude", "hanon 5", "trills"):
            self.search(page, query)
        self.assertEqual(asked.count("catalogue.json"), 1)
        asked.clear()
        page.goto(f"{self.root}piece/{HANON}05.html")
        page.wait_for_load_state("load")
        self.assertNotIn("catalogue.json", asked)

    def test_without_the_catalogue_the_search_says_so_and_the_lists_stay(self):
        context = self.browser.new_context(**PHONE)
        self.addCleanup(context.close)
        context.route("**/catalogue.json", lambda route: route.abort())
        page = context.new_page()
        page.goto(self.root + "index.html")
        page.locator("#search").press_sequentially("etude", delay=20)
        page.wait_for_function("document.querySelector('.found').textContent.includes('could not be loaded')")
        self.assertTrue(page.get_by_role("heading", name="Browse").is_visible())

    def test_the_page_stays_put_when_a_search_shortens_it(self):
        # Tall enough that the list scrolls and an empty search does not.
        page = self.open("pieces.html", viewport={"width": 1280, "height": 1000})
        # The made-up library's banner makes every page scroll a little; the real site has none.
        page.get_by_text("TEST DATA:").evaluate("banner => banner.remove()")
        main = page.locator("main")
        before = main.bounding_box()["x"]
        self.assertEqual(self.search(page, "zzz"), [])  # the long list goes, and the page no longer scrolls
        self.assertEqual(main.bounding_box()["x"], before)

    def test_without_javascript_everything_can_still_be_browsed(self):
        page = self.open("index.html", java_script_enabled=False, **PHONE)
        page.get_by_role("link", name="All pieces").first.click()
        page.get_by_role("link", name="Exercise No. 20").click()
        self.assertEqual(page.locator("h1").inner_text(), "The Virtuoso Pianist, Exercise No. 20")

    def test_a_wrong_address_gets_a_styled_page_with_working_links(self):
        page = self.open("piece/no-such-piece.html")
        self.assertEqual(page.locator("h1").inner_text(), "Page not found")
        self.assertIn("Georgia", page.evaluate("getComputedStyle(document.body).fontFamily"))
        page.get_by_role("link", name="Search the library").click()
        page.wait_for_url("**/Library/index.html")


if __name__ == "__main__":
    unittest.main()
