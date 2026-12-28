"""Engrave every piece's PDF with Euterpes and pack its files.

    python site/engrave.py                               # into build/files/, with euterpes-cli on the PATH
    python site/engrave.py --euterpes path/to/euterpes-cli
    python site/engrave.py --pack                        # only the zips, of PDFs that are there already
    python site/build_site.py --files build/files        # the site, with the PDFs and zips

Each piece gets ``<path>/<id>.pdf``, Euterpes' own export of its score, ``<path>/<id>-optimized.pdf``,
the same music on A4 with even margins (see ``optimize.py``) and a contents page one can click
(see ``contents.py``). A book is put together from the pieces it contains (see ``books.py``).
Both PDFs say in their properties what they are and whose; search engines show that as the title.
``<path>/<id>.zip`` holds the score, both PDFs, ``metadata.json`` and any pictures the score names.
A score in which Euterpes reports a problem is not engraved: an older Euterpes than the score needs
would otherwise set it wrongly without a word.
"""

from __future__ import annotations

import argparse
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile
from collections.abc import Sequence
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from books import BookError, bind_facsimile, bind_optimized, contained  # noqa: E402
from contents import ContentsError, link_contents  # noqa: E402
from library import Library, LibraryError, full_name, load  # noqa: E402
from optimize import optimize  # noqa: E402

REPO = Path(__file__).resolve().parent.parent


class EngraveError(RuntimeError):
    pass


def run(command: Sequence[str], *arguments: str) -> None:
    """One Euterpes command; what it says is the error if it fails."""
    done = subprocess.run(  # noqa: S603 - the command is the caller's, the arguments are our own files
        [*command, *arguments],
        capture_output=True,
        encoding="utf-8",
        errors="replace",
        env={**os.environ, "PYTHONUTF8": "1"},
    )
    if done.returncode != 0:
        raise EngraveError((done.stdout + done.stderr).strip() or f"Euterpes ended with code {done.returncode}")


def export_text(text: str, pdf: Path, score: Path, command: Sequence[str]) -> None:
    """Export a text made from ``score``, from a file of its own with the score's pictures beside it."""
    with tempfile.TemporaryDirectory() as folder:
        copy = Path(folder) / score.name
        copy.write_text(text, encoding="utf-8")
        for picture in score.parent.glob("*.png"):
            shutil.copyfile(picture, copy.parent / picture.name)
        run(command, "export", str(copy), "-o", str(pdf))


def engrave_optimized(score: Path, pdf: Path, command: Sequence[str]) -> None:
    """Export the optimized edition."""
    try:
        text = optimize(score.read_text(encoding="utf-8"))
    except ValueError as error:
        raise EngraveError(str(error)) from error
    export_text(text, pdf, score, command)
    try:
        link_contents(pdf, text)
    except ContentsError as error:
        raise EngraveError(str(error)) from error


def bind(library: Library, piece: dict, out: Path, command: Sequence[str]) -> None:
    """Write both editions of a book, from its front pages and the PDFs of the pieces it contains."""
    parts = [library.pieces[part] for part in contained(piece)]
    score, book = library.file(piece, ".ly"), out / piece["path"] / piece["id"]
    pdf, optimized = Path(f"{book}.pdf"), Path(f"{book}-optimized.pdf")
    paths = [out / part["path"] / part["id"] for part in parts]
    export = lambda text, to: export_text(text, to, score, command)  # noqa: E731
    text = score.read_text(encoding="utf-8")
    try:
        pages = [part["source_pages"] for part in parts]
        bind_facsimile(text, list(zip(pages, (Path(f"{path}.pdf") for path in paths), strict=True)), pdf, export)
        named = bind_optimized(optimize(text), [Path(f"{path}-optimized.pdf") for path in paths], optimized, export)
        link_contents(optimized, named)
    except (ValueError, OSError) as error:  # OSError: a piece of the book was not engraved
        raise EngraveError(str(error)) from error


def name_pdf(pdf: Path, title: str, author: str) -> None:
    """Write the title and the author into a PDF's properties; one that has them already is left alone."""
    from pypdf import PdfReader, PdfWriter

    names = {"/Title": title, "/Author": author}
    said = PdfReader(pdf).metadata or {}
    if all(said.get(key) == value for key, value in names.items()):
        return
    writer = PdfWriter(clone_from=pdf)
    writer.add_metadata(names)
    writer.xmp_metadata = None  # a second copy of the properties, with the file's name for a title
    writer.write(pdf)


def pack(library: Library, piece: dict, out: Path) -> None:
    """Name the two PDFs of one piece in ``out`` and write its zip, with its files in the library."""
    score, book = library.file(piece, ".ly"), out / piece["path"] / piece["id"]
    pdf, optimized = Path(f"{book}.pdf"), Path(f"{book}-optimized.pdf")
    if score is None or not pdf.is_file() or not optimized.is_file():
        raise EngraveError("its score or a PDF of it is missing")
    name_pdf(pdf, f"{full_name(piece)} (facsimile)", library.byline(piece))
    name_pdf(optimized, full_name(piece), library.byline(piece))
    parts = [library.file(library.pieces[part], ".ly") for part in contained(piece)]
    pictures = sorted(score.parent.glob("*.png"))  # the score names them, so it needs them
    with zipfile.ZipFile(f"{book}.zip", "w", zipfile.ZIP_DEFLATED) as archive:
        for path in (score, *parts, *pictures, pdf, optimized, library.file(piece, "")):
            if path is not None:
                archive.write(path, path.name)


def engrave_piece(library: Library, piece: dict, out: Path, command: Sequence[str]) -> None:
    """Write the two PDFs and the zip of one piece."""
    score = library.file(piece, ".ly")
    folder = out / piece["path"]
    pdf = folder / f"{piece['id']}.pdf"
    optimized = folder / f"{piece['id']}-optimized.pdf"
    packed = folder / f"{piece['id']}.zip"
    for old in (pdf, optimized, packed):  # a failure must not leave an earlier one behind
        old.unlink(missing_ok=True)
    if score is None:
        raise EngraveError("its .ly is not in its folder")
    run(command, "check", str(score))
    folder.mkdir(parents=True, exist_ok=True)
    if contained(piece):
        bind(library, piece, out, command)
    else:
        run(command, "export", str(score), "-o", str(pdf))
        engrave_optimized(score, optimized, command)
    if not pdf.is_file() or not optimized.is_file():
        raise EngraveError("Euterpes wrote no PDF")
    pack(library, piece, out)
    print(f"engraved {piece['id']}", flush=True)


def engrave(data: Path, out: Path, command: Sequence[str], jobs: int = 1) -> int:
    """Write the PDFs and zip of every piece of the library in ``data``; returns how many pieces."""
    library = load(data)

    def problem(piece: dict) -> str:
        try:
            engrave_piece(library, piece, out, command)
        except EngraveError as error:
            return f"{piece['id']}: {error}"
        return ""

    with ThreadPoolExecutor(max_workers=jobs) as workers:  # each only waits for its own Euterpes
        books = [piece for piece in library.ordered if contained(piece)]
        pieces = [piece for piece in library.ordered if not contained(piece)]
        failed = [said for some in (pieces, books) for said in list(workers.map(problem, some)) if said]
    if failed:
        raise EngraveError("not engraved:\n" + "\n".join(failed))
    return len(library.ordered)


def pack_all(data: Path, out: Path) -> int:
    """Write the zip of every piece whose PDFs are in ``out`` already; returns how many pieces."""
    library = load(data)
    for piece in library.ordered:
        try:
            pack(library, piece, out)
        except EngraveError as error:
            raise EngraveError(f"{piece['id']}: {error}") from error
    return len(library.ordered)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Engrave the library's PDFs with Euterpes.")
    parser.add_argument("--data", type=Path, default=REPO, help="folder with library/ and vocabulary/")
    parser.add_argument("--out", type=Path, default=REPO / "build" / "files", help="default: build/files")
    parser.add_argument("--euterpes", default="euterpes-cli", help="Euterpes' command-line program")
    parser.add_argument("--jobs", type=int, default=1, help="how many pieces to engrave at a time (default: 1)")
    parser.add_argument("--pack", action="store_true", help="only write the zips: the PDFs are in --out already")
    args = parser.parse_args(argv)
    program = shutil.which(args.euterpes)
    if program is None and not args.pack:
        print(f"error: {args.euterpes} was not found: install Euterpes or give --euterpes", file=sys.stderr)
        return 1
    try:
        if args.pack:
            count = pack_all(args.data, args.out)
        else:
            count = engrave(args.data, args.out, [program], max(args.jobs, 1))
    except (EngraveError, LibraryError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    print(f"{count} pieces -> {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
