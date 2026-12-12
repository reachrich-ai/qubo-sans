# RiQi Sans

RiQi Sans is a geometric, Latin-first typeface with concentric rounded corners. Version 1.6.0 includes static Regular (550) and Bold (700) faces in TTF and WOFF2.

![RiQi Sans app splash mockup](assets/RiQiSans_V1.6_Mockup_Preview.png)

- 97 glyphs per face, with 96 mapped characters.
- Equal-width digits for financial tables and 200 kerning pairs per face, available through OpenType GPOS and a legacy kern table.
- SVG wordmark examples for RiQi, RIQI.AI and ReachRich.

![RiQi Sans specimen](assets/RiQiSans_V1.6_Specimen.png)

## Use

Install the two files in `fonts/ttf/` for desktop use. For a website, copy `css/` and `fonts/` together to preserve the relative paths, then load `css/riqi-sans.css`. Use `font-family: "RiQi Sans", sans-serif` and request weight `550` or `700`. Use a fallback for scripts outside the font's character coverage.

## Edit and build

The editable TrueType XML masters in `source/` were recovered from the supplied v1.6.0 TTFs. They contain the glyph outlines, character mapping, spacing, kerning and font metadata. The original procedural generator was not included in the release archive.

```sh
python3 -m pip install -r requirements-build.txt
python3 scripts/build.py
python3 scripts/build.py --check
```

The pinned build dependencies reproduce the checked-in TTF and WOFF2 files from the editable masters.

## License

The font software, including the editable masters, build script and documentation, is distributed under the [SIL Open Font License 1.1](LICENSE), with the Reserved Font Name **RiQi Sans**. See [release provenance](COMPLIANCE.md) for details.

## Downloads

- [RiQi Sans v1.6.0](https://github.com/reachrich-ai/riqi-sans/releases/tag/v1.6.0) contains the current font family, editable TTX masters, and the reproducible build.
- [RiQi Sans Legacy v3.1.0](https://github.com/reachrich-ai/riqi-sans/releases/tag/v3.1.0) contains the earlier family under its new `RiQi Sans Legacy` name. The original `v3.1.0` Git tag, Qubo Sans paths, and old download links are retained for compatibility. Their copyright notice is preserved in [LICENSE-LEGACY](LICENSE-LEGACY).

Current SVG examples are in [assets](assets).
