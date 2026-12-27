"""Compile one fixture with every theme and compare each rasterized page."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def pages(pdf):
    data = subprocess.check_output(["pdftoppm", "-r", "90", pdf])
    offset = 0
    while offset < len(data):
        magic, size, maximum, _ = data[offset:].split(b"\n", 3)
        assert magic == b"P6" and maximum == b"255"
        width, height = map(int, size.split())
        end = offset + len(size) + 8 + width * height * 3
        yield hashlib.sha256(data[offset:end]).hexdigest()
        offset = end
    assert offset == len(data)


def check(theme, args, folder, expected):
    pdf = folder / f"{theme}.pdf"
    command = ["typst", "compile", "--root", ROOT]
    if theme != "classic":
        command.extend(["--input", f"theme={theme}"])
    for path in args.font_path:
        command.extend(["--font-path", path])
    subprocess.run([*command, ROOT / "tests/reference.typ", pdf], check=True)
    text = subprocess.check_output(["pdftotext", "-layout", pdf, "-"]).decode()
    final = text.rstrip().split("\f")[-1]
    assert final.index("Algebra") < final.index("A function.") < final.index("Zero")
    for label in ("Contents", "Glossary", "Proofs", "Additional proofs", "Thm. 1"):
        assert label in text, f"{theme} is missing {label}"
    assert text.split().count("TODO") == 1
    actual = list(pages(pdf))
    if args.update:
        return actual
    assert len(actual) == len(expected), f"{theme} page count changed"
    for page, (old, new) in enumerate(zip(expected, actual), 1):
        assert old == new, f"{theme} page {page} changed"
    print(f"{theme} passed ({len(actual)} pages)")
    return actual


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--font-path", action="append", default=[])
    parser.add_argument("--update", action="store_true")
    options = parser.parse_args()
    path = ROOT / "tests/pages.json"
    baselines = {} if options.update else json.loads(path.read_text())
    with tempfile.TemporaryDirectory() as directory:
        for name in ("classic", "modern", "notebook"):
            baselines[name] = check(name, options, Path(directory), baselines.get(name))
    if options.update:
        path.write_text(json.dumps(baselines, indent=2) + "\n")
