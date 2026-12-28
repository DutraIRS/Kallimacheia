"""Write the static site.

    python site/build_site.py                      # the repository's library, into build/site/
    python site/build_site.py --base-path /Kallimacheia

See site/README.md.
"""

from __future__ import annotations

import argparse
import asyncio
import json
import shutil
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from rational.export import export_site  # noqa: E402

from library import Library, LibraryError, load  # noqa: E402
from pages import CATALOGUE, catalogue, not_found_app, site_app  # noqa: E402

REPO = Path(__file__).resolve().parent.parent
MARKER = "Written by site/build_site.py. The whole folder is rebuilt each time.\n"


class BuildError(RuntimeError):
    pass


def empty(out: Path, keep: tuple[Path, ...]) -> None:
    """Remove an earlier build, and nothing else."""
    out = out.resolve()
    for folder in keep:
        if out == folder.resolve() or out in folder.resolve().parents:
            raise BuildError(f"refusing to build into {out}: it holds {folder}")
    if not out.exists():
        return
    if not out.is_dir():
        raise BuildError(f"{out} is a file")
    marker = out / ".nojekyll"
    if any(out.iterdir()) and not (marker.is_file() and marker.read_text(encoding="utf-8") == MARKER):
        raise BuildError(f"{out} is not empty and was not written by this script; choose another --out")
    shutil.rmtree(out)


def build(
    data: Path = REPO,
    out: Path = REPO / "build" / "site",
    *,
    files: Path | None = None,
    base_path: str = "",
    site_url: str | None = None,
    repository: str | None = None,
    year: int | None = None,
) -> Library:
    """Export the library in ``data`` to ``out``; returns the library it wrote."""
    library = load(data, files)
    missing = [piece["id"] for piece in library.pieces.values() if library.file(piece, ".ly") is None]
    if missing:
        raise BuildError(f"catalogue.json lists pieces whose .ly is not in its folder: {', '.join(missing[:5])}")
    empty(out, keep=(data, REPO))
    options = {"repository": repository, "year": year}

    async def export() -> None:
        pages = site_app(library, site_url=site_url, **options)
        main = await export_site(pages, out, relative=True, not_found=False)
        lost = await export_site(not_found_app(library, **options), out, base_path=base_path, not_found=False)
        skipped = main.skipped + lost.skipped
        if skipped:
            raise BuildError("pages not written: " + "; ".join(f"{url} ({why})" for url, why in skipped[:5]))
        print(f"{len(main.pages) + len(lost.pages)} pages, {len(library.pieces)} pieces -> {out}")

    out.mkdir(parents=True, exist_ok=True)
    (out / ".nojekyll").write_text(MARKER, encoding="utf-8", newline="\n")  # or Pages would hide _rational/
    asyncio.run(export())
    table = json.dumps(catalogue(library), ensure_ascii=False, separators=(",", ":"))
    (out / CATALOGUE).write_text(table, encoding="utf-8", newline="\n")

    for piece in library.pieces.values():
        target = out / piece["path"]
        for suffix in (".ly", "", ".pdf", "-optimized.pdf", ".zip"):
            source = library.file(piece, suffix)
            if source is not None:
                target.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(source, target / source.name)
    for warning in library.warnings:
        print(f"warning: {warning}", file=sys.stderr)
    return library


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Write the Kallimacheia static site.")
    parser.add_argument("--data", type=Path, default=REPO, help="folder with catalogue.json and vocabulary/")
    parser.add_argument("--files", type=Path, help="folder holding <path>/<id>.pdf and .zip (default: --data)")
    parser.add_argument("--out", type=Path, default=REPO / "build" / "site", help="default: build/site")
    parser.add_argument("--base-path", default="", help="URL prefix of the published site, for its 404 page")
    parser.add_argument("--site-url", help="the published site's address: adds what search engines read")
    parser.add_argument("--repo-url", help="link to the source repository from the About page")
    args = parser.parse_args(argv)
    try:
        build(
            args.data,
            args.out,
            files=args.files,
            base_path=args.base_path,
            site_url=args.site_url,
            repository=args.repo_url,
        )
    except (BuildError, LibraryError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
