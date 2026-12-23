# Seldovia Font

Seldovia is a modified version of Microsoft Selawik. The source here contains the editable Light, Regular, and Bold UFO masters, the associated glyph outlines and metadata, kerning feature data, the Superpolator 3 project, and a standard Designspace document for building the variable font.

The original Selawik design is credited to Aaron Bell and Microsoft Corporation. The Seldovia modifications in this package are by Galactic Horizons LLC. Microsoft’s original copyright, trademark, and Reserved Font Name notices are retained in the source metadata and license. The modified family is named **Seldovia**.

Since Selawik hasn't been updated in over a decade, Seldovia is designed to address known shortcomings of Selawik. These include:
- The capital A crossbar was raised to the vertical position of the E mid-stroke in each weight. Its horizontal extent is trimmed to the A's outer leg intersections at the upper edge of the bar. The leg contours and the upper counter remain unchanged.
- The terminal on the lowercase b stem was squared at the baseline. The upper stem terminals on p, q, r, n, and m were squared by extending their short diagonal endings to flat horizontal caps.
- The Bold cent, dollar, and oslash strokes were made continuous to match the corresponding Light and Regular masters and to make the glyph outlines interpolate across the weight axis.
- Contour order was aligned between the Light, Regular, and Bold masters for quotedblleft and quotedblright.
- Seldovia has font variable support. This is found in the TrueType variable font with a continuous Weight (wght) axis from 300 to 700, defaulting to 400. It includes Light, Semilight, Regular, Semibold, and Bold.
- Kerning is updated to be consistent with Segoe UI.

## Contents

- `Source Files/UFO/Seldovia-Light.ufo`, `Seldovia-Regular.ufo`, and `Seldovia-Bold.ufo`: editable UFO masters. Each includes `.glif` glyph outlines and the UFO `.plist` metadata, groups, kerning, and glyph contents.
- `Source Files/UFO/Seldovia.sp3`: Superpolator 3 designspace with relative paths to the three masters.
- `Source Files/Seldovia.designspace`: standard one-axis Designspace with `wght` from 300 to 700 and named instances at 300, 350, 400, 600, and 700.
- `Source Files/build-variable.py`: builds the variable TrueType font from the UFO masters.
- `Source Files/gdef-glyph-classes.json`: audited glyph classes used to retain base/mark classification in the build.
- `Source Files/KERNING.md`: notes on the added kerning data.
- `Source Files/OUTLINE-CHANGES.md`: outline changes included in the masters, including variable compatibility fixes.
- `Fonts/Seldovia-VF.ttf`: built variable font.
- `Fonts/Static/`: static named instances generated from the variable font and TrueType autohinted.
- `LICENSE.txt`: SIL Open Font License 1.1 and required upstream notices.

## Build the variable font

Install Python 3 with `fontTools`, `ufoLib2`, and `ufo2ft`, then run:

```sh
python3 "Source Files/build-variable.py"
```

The script writes `Fonts/Seldovia-VF.ttf`. The variable font has one continuous `wght` axis from 300 (Light) through 400 (Regular) to 700 (Bold). Semilight (350) and Semibold (600) are named instances. The variable font is unhinted; the static instance TTFs are autohinted.

The `.sp3` project is for Superpolator 3 and may require that legacy application.

## License and attribution

This font software is licensed under the SIL Open Font License 1.1. Keep `LICENSE.txt` and the attribution and Reserved Font Name notices when redistributing. This modified font uses the name Seldovia, not the Reserved Font Name Selawik.
