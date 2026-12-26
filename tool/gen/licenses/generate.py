"""Collects the licences of what is compiled into the Rust library.

Not run by hand: tool/gen/rust_licenses.sh asks cargo which crates those are
and calls this, and tool/check/rust_licenses.sh runs `--check`.

    generate.py <metadata.json>...   write the asset; one file of
                                     `cargo metadata --filter-platform` per
                                     target the app is built for
    generate.py --check              fail when rust/Cargo.lock has changed
                                     since the asset was written

The asset, assets/licenses/rust.json.zlib, is JSON compressed with zlib:

    {"lock": "<sha-256 of rust/Cargo.lock>",
     "licenses": [{"packages": ["serde 1.0.228 (Rust)"], "text": "..."}]}

A text that several crates have in common is there once. Where the texts come
from:

    crates            the licence files in the crate's source. One without any
                      gets the text of its SPDX expression, from the files
                      beside this one, and the run fails when there is none
    QuakeNeko crates  the LICENSE of the QuakeNeko repository
    travel times      `licence` and `citation` in the engine's catalogue
    default depths    the notice at the head of the grid
    fonts             the notice inside each font

`--check` needs python3 and nothing else. Writing the asset reads TOML, so it
needs Python 3.11.
"""

import gzip
import hashlib
import json
import os
import pathlib
import re
import struct
import sys
import zlib

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LOCK = ROOT / "rust" / "Cargo.lock"
ASSET = ROOT / "assets" / "licenses" / "rust.json.zlib"
REGENERATE = "tool/gen/rust_licenses.sh"

LICENCE_FILE = re.compile(r"(licen[sc]e|copying|copyright|notice|unlicense)", re.I)
SOURCE_FILE = {".rs", ".c", ".h", ".py", ".go", ".json", ".toml", ".yml", ".yaml"}
# Not compiled into the library.
NOT_BUILT = {"tests", "test", "benches", "examples", "fuzz", "target", ".git"}

# A path of the machine the asset was written on. The licences themselves only
# have URLs, whose paths follow a host.
MACHINE_PATH = re.compile(r"(?<![\w.:/-])(/(Users|home|root|private|tmp|var)/|[A-Za-z]:\\)")


class Problem(Exception):
    """Something that has to be put right before the asset can be written."""


def lock_hash():
    # The same on a checkout that writes CRLF.
    return hashlib.sha256(LOCK.read_bytes().replace(b"\r\n", b"\n")).hexdigest()


def tidy(text):
    return "\n".join(line.rstrip() for line in text.splitlines()).strip("\n")


def read(path):
    return tidy(path.read_text(encoding="utf-8", errors="replace"))


def linked_crates(metadata):
    """The packages `metadata`'s root is built with, itself left out.

    Only normal dependencies: what a crate needs for its tests, or to run its
    build script, is not in the library.
    """
    packages = {package["id"]: package for package in metadata["packages"]}
    nodes = {node["id"]: node for node in metadata["resolve"]["nodes"]}
    root = metadata["resolve"]["root"]
    seen, queue = {root}, [root]
    while queue:
        for dep in nodes[queue.pop()]["deps"]:
            normal = any(kind["kind"] is None for kind in dep["dep_kinds"])
            if normal and dep["pkg"] not in seen:
                seen.add(dep["pkg"])
                queue.append(dep["pkg"])
    return {id: packages[id] for id in seen - {root}}


def is_licence(path):
    """Whether `path` is named like one, and is not code."""
    return LICENCE_FILE.match(path.name) and path.suffix.lower() not in SOURCE_FILE


def files_in(directory):
    return {path for path in directory.iterdir() if path.is_file() and is_licence(path)}


def own_files(crate):
    """The licence files of `crate` itself."""
    directory = pathlib.Path(crate["manifest_path"]).parent
    found = files_in(directory)
    if crate["license_file"]:
        found.add(directory / crate["license_file"])
    if not found and (crate["source"] or "").startswith("git+"):
        # A workspace has its licence at the root of the repository.
        for parent in directory.parents:
            found = files_in(parent)
            if found or (parent / ".git").exists():
                break
    return sorted(found)


def nested_files(crate):
    """Those of the code `crate` took over from others."""
    directory = pathlib.Path(crate["manifest_path"]).parent
    found = set()
    for here, folders, _ in os.walk(directory):
        folders[:] = sorted(set(folders) - NOT_BUILT)
        if pathlib.Path(here) != directory:
            found |= files_in(pathlib.Path(here))
    return sorted(found)


def spdx_text(crate):
    """The text of the first licence `crate` offers that is beside this file."""
    expression = crate["license"] or ""
    for name in re.split(r"\s+OR\s+|\s*/\s*", expression):
        path = HERE / f"{name}.txt"
        if re.fullmatch(r"[\w.-]+", name) and path.is_file():
            authors = ", ".join(re.sub(r"\s*<.*?>", "", author) for author in crate["authors"])
            by = f", by {authors}" if authors else ""
            return f"{crate['name']}{by}. Licence: {expression}.\n\n{read(path)}"
    raise Problem(
        f"{crate['name']} {crate['version']} has no licence file, and {HERE.name}/ has no "
        f"text for {expression or 'a crate that names no licence'!r}. Add <SPDX id>.txt there."
    )


def crate_licences(crates):
    for crate in crates:
        name = f"{crate['name']} {crate['version']} (Rust)"
        own = [read(path) for path in own_files(crate)] or [spdx_text(crate)]
        for text in own + [read(path) for path in nested_files(crate)]:
            yield name, text


def model_licences(assets):
    import tomllib

    catalogue = (assets / "traveltime" / "catalog.toml").read_text(encoding="utf-8")
    for model in tomllib.loads(catalogue)["model"]:
        yield model["name"], f"{model['licence']}\n\n{model['citation']}"


def depth_licence(assets):
    lines = gzip.decompress((assets / "depth" / "default_depth_0p5.csv.gz").read_bytes())
    notice = dict(
        line[2:].split(": ", 1)
        for line in lines.decode("utf-8").splitlines()
        if line.startswith("# ") and ": " in line
    )
    yield "Default depths", "\n\n".join(notice[key] for key in ("licence", "source", "method"))


def font_names(path):
    """The English texts of a font's `name` table, by their number."""
    data = path.read_bytes()
    count = struct.unpack(">H", data[4:6])[0]
    tables = [struct.unpack(">4sIII", data[at : at + 16]) for at in range(12, 12 + 16 * count, 16)]
    start = next(offset for tag, _, offset, _ in tables if tag == b"name")
    _, records, texts = struct.unpack(">HHH", data[start : start + 6])
    names = {}
    for record in range(records):
        at = start + 6 + 12 * record
        platform, _, language, name, length, offset = struct.unpack(">6H", data[at : at + 12])
        if platform == 3 and language == 0x409:
            raw = data[start + texts + offset :][:length]
            names[name] = raw.decode("utf-16-be")
    return names


def font_licences(assets):
    copyright_notice, full_name, licence = 0, 4, 13
    for path in sorted((assets / "fonts").iterdir()):
        if path.suffix not in (".otf", ".ttf"):
            continue
        names = font_names(path)
        if not names.get(licence):
            raise Problem(f"{path.name} names no licence")
        text = f"{names[copyright_notice]}\n\n{names[licence]}"
        if "SIL Open Font License" in text:
            text += f"\n\n{read(HERE / 'OFL-1.1.txt')}"
        yield names[full_name], tidy(text)


def merged(licences):
    """One entry per text, with every package that has it."""
    entries = {}
    for package, text in licences:
        # Line breaks differ between copies of one licence, and nothing else does.
        entry = entries.setdefault(" ".join(text.split()), {"packages": set(), "text": text})
        entry["packages"].add(package)
    return sorted(
        ({"packages": sorted(e["packages"]), "text": e["text"]} for e in entries.values()),
        key=lambda entry: (entry["packages"], entry["text"]),
    )


def write(files):
    crates = {}
    for file in files:
        crates.update(linked_crates(json.loads(pathlib.Path(file).read_text(encoding="utf-8"))))
    if sys.version_info < (3, 11):
        raise Problem("this needs Python 3.11 or later")
    engine = next(crate for crate in crates.values() if crate["name"] == "qn-engine")
    assets = pathlib.Path(engine["manifest_path"]).parents[2] / "assets"
    licences = merged(
        [
            *crate_licences(sorted(crates.values(), key=lambda c: (c["name"], c["version"]))),
            *model_licences(assets),
            *depth_licence(assets),
            *font_licences(assets),
        ]
    )
    text = json.dumps({"lock": lock_hash(), "licenses": licences}, ensure_ascii=False)
    ASSET.parent.mkdir(parents=True, exist_ok=True)
    ASSET.write_bytes(zlib.compress(text.encode("utf-8"), 9))
    check()
    print(f"{len(crates)} crates, {len(licences)} texts, {ASSET.stat().st_size} bytes")


def check():
    try:
        text = zlib.decompress(ASSET.read_bytes()).decode("utf-8")
        content = json.loads(text)
    except (OSError, ValueError, zlib.error) as error:
        raise Problem(f"{ASSET.relative_to(ROOT)} cannot be read: {error}") from error
    if content.get("lock") != lock_hash():
        raise Problem(
            "rust/Cargo.lock has changed since the licences of its crates were collected"
        )
    for entry in content["licenses"]:
        if found := MACHINE_PATH.search(entry["text"]):
            around = entry["text"][max(0, found.start() - 20) : found.end() + 40]
            raise Problem(f"{entry['packages'][0]} has a path of this machine: {around!r}")


def main(args):
    try:
        check() if args == ["--check"] else write(args)
    except Problem as problem:
        print(f"  ✗ {problem}\n    Run {REGENERATE} and commit the result.", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
