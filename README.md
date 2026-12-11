# Qubo Sans

An original, copyright-safe geometric squircle sans-serif typeface (**Regular 550** & **Bold 700**) built from scratch with pure mathematical superellipse geometry. Designed for brand wordmarks, fintech/quant terminals, and crisp numeric UI displays.

![Qubo Sans V3.1 Specimen](./assets/QuboSans_V3.1_Final_Specimen.png)

## Highlights (V3.1)

- **Squircle Architecture ("又圆又方正")**: Continuous superellipse curvature paired with wide, architectural proportions and a structured low-waist `R`.
- **Optical-Safe Open Letters + Solid Digits**: Unified breathing-gap openings across all 15 enclosed letters (`A B D O P Q R`, `a b d e g o p q`) paired with **100% solid digits (`0–9`)** for effortless letter-vs-number separation.
- **Unmistakable Character Distinction**:
  - `D` (crisp flat vertical spine + sweeping dome + bottom-left gap) vs `O` (symmetric squircle + bottom-center gap) vs `0` (solid narrower squircle + centered dot)
  - `I` (horizontal serifs) vs `l` (rounded-square bottom-right hook) vs `1` (crisp top flag)
  - `Q` (pure outer bottom-right tail that never intrudes into the inner counter)
- **Tabular Figures (`0–9`) & Aligned `+/-`**: All digits lock strictly to `750u` (Regular) / `780u` (Bold) advance width, and `+` / `-` share identical width so live financial quotes and percentage columns never jitter.
- **99 Native Kerning Pairs & 97 Glyphs**: Covers `A–Z`, `a–z`, `0–9`, standard punctuation, plus `¥ € $ % & @ # * [ ] { } < > | ~ — ·`.
- **Ultra-Lightweight Web Ready**: WOFF2 files are ~11 KB per weight.

## Repository Structure

```text
qubo-sans/
├── assets/
│   └── QuboSans_V3.1_Final_Specimen.png
├── css/
│   └── qubo-sans.css
├── fonts/
│   ├── ttf/
│   │   ├── QuboSans-Regular.ttf
│   │   └── QuboSans-Bold.ttf
│   └── woff2/
│       ├── QuboSans-Regular.woff2
│       └── QuboSans-Bold.woff2
├── LICENSE
├── README.md
└── publish.sh
```

## Quick Start (Web)

Copy `fonts/` and `css/qubo-sans.css` into your project and import the stylesheet:

```html
<link rel="stylesheet" href="./css/qubo-sans.css" />
```

```css
.brand-heading {
  font-family: 'Qubo Sans', -apple-system, BlinkMacSystemFont, 'PingFang SC', sans-serif;
  font-weight: 700;
  font-kerning: normal;
}
```

## Quick Start (Desktop)

Install both files in `fonts/ttf/` (`QuboSans-Regular.ttf` and `QuboSans-Bold.ttf`). Both weights share the unified family name **Qubo Sans** with standard OS/2 & macStyle flags.

## License

Released under the **SIL Open Font License 1.1** (`LICENSE`). Free for personal and commercial use, web embedding, and redistribution.
