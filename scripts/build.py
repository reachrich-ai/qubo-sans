"""Build the RiQi Sans TTF and WOFF2 releases from editable TTX masters."""

import argparse
from io import BytesIO
from pathlib import Path

from fontTools.ttLib import TTFont


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="Verify that the committed font binaries match the sources.",
    )
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    mismatches = []

    for weight in ("Regular", "Bold"):
        source = root / "source" / f"RiQiSans-{weight}.ttx"
        with BytesIO() as ttf, BytesIO() as woff2:
            with TTFont(recalcTimestamp=False) as font:
                font.importXML(source)
                font.save(ttf)
            with TTFont(ttf, recalcTimestamp=False) as font:
                font.flavor = "woff2"
                font.save(woff2)

            for extension, data in (("ttf", ttf.getvalue()), ("woff2", woff2.getvalue())):
                target = root / "fonts" / extension / source.with_suffix(f".{extension}").name
                relative_target = target.relative_to(root)
                if args.check:
                    if not target.is_file() or target.read_bytes() != data:
                        mismatches.append(str(relative_target))
                else:
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes(data)
                    print(relative_target)

    if mismatches:
        parser.exit(1, "Rebuild required for " + ", ".join(mismatches) + "\n")
    if args.check:
        print("TTF and WOFF2 files match the TTX sources.")


if __name__ == "__main__":
    main()
