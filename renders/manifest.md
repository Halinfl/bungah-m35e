# M35-LR Render, CAD & Mesh Manifest (v0.2-dev)

> **Status:** CAD CONCEPT · UNBUILT · NOT FLOWN · NOTHING WEIGHED. The M35-LR is a 5.0-inch cell-spine chassis concept; every mass and endurance figure is a target or estimate, not a flight result. Endurance: **24–28 min outdoor (est) · 33 min calm-air cruise target (unbuilt)**.
>
> Source of the files listed here: the copies served live on bungah.com (site build `bungah-com@3ca433b`). Paths are relative to the repository root. Hashes and byte counts are computed from the files themselves.

Format: `filename · SHA-256 · bytes · dimensions / triangles · one-line description`

| Filename | SHA-256 | Bytes | Dimensions / Triangles | One-Line Description |
|---|---|---:|---|---|
| `renders/lr-hero.png` | `35d560c660be755da81493c16b795bc6d5b8a4dddc40e4602f3d33f05c07d1dc` | 513,612 | 1280×720 PNG (RGB) | CONCEPT RENDER · UNBUILT: Bungah M35-LR 5-inch cell-spine quadrotor, three-quarter front view in a dark studio on an opaque #0E0E10 background, showing the exposed 3×18650 cell spine, amber collars, camera beak and 5-inch props. |
| `renders/lr-hero-mobile.png` | `a0b56204fd61c5306a43c41ddb8bd59dc5fe068eb865e1858c027f3a8e036e4f` | 505,314 | 900×1100 PNG (RGB) | CONCEPT RENDER · UNBUILT: portrait crop of lr-hero.png for viewports ≤ 640 px, tightly framed on the three-quarter front beak, cell spine, amber collars, camera underside and inner arms on the dark #0E0E10 background. |
| `renders/lr-side-ortho.png` | `1210d2f3f3db667e823cdea4d1aa843c8ff82fa4f1aa22a0597bedda59948417` | 113,399 | 2000×1400 PNG (RGBA, opaque) | Bungah M35-LR flat side orthographic elevation on a dark background, captioned "236 G TARGET · 24–28 MIN OUTDOOR (EST) · 33 MIN CRUISE TARGET (UNBUILT) · 3×18650", annotated with amber collars at x = ±21 mm, inverted 25.5 AIO at z = −14.2 mm, CG 0 · 50.4% span, 14×14 camera beak +8° · 6 mm below spine, and 3×18650 cell spine · zero top deck. |
| `renders/lr-top.png` | `fb4ef3d0590ad29eb83fbfe9b3bcaf685e934c287f07620c951a173ae32be1f1` | 84,807 | 2000×1400 PNG (RGBA, opaque) | Bungah M35-LR top plan orthographic view, nose up, on a dark background, showing the single axial nose 18650 cell, the twin rear 18650 cells, two amber collars, the central frame, and four 5.0-inch three-blade props on a 225 mm wheelbase. |
| `renders/lr-tail-detail.png` | `ee118ff254bb9945f34fb79f2a9a92e99d0a2f7027f756896addd44d2ecffcd1` | 163,445 | 2000×1400 PNG (RGBA, opaque) | CAD render of the Bungah M35-LR rear, captioned "TAIL DETAIL · CELL ENDS & BALANCE PORT" and "REAR COLLAR X = −21 MM · 39.4 MM WAIST", showing the twin rear 18650 cell ends with the balance-port tail piece, amber collars, the inverted AIO beneath, hollow box arms, and a 0–30 mm scale. |
| `renders/lr-exploded.png` | `72c35a8f0367e4e67ef0b2c610ac77fb13ccecdea442e757b1eaec0532bc28cf` | 227,205 | 2000×1400 PNG (RGBA, transparent) | Bungah M35-LR exploded CAD assembly on a transparent background, separating the 3×18650 cells, amber collars, hollow PA-CF box arms, motors, 5.0-inch props, inverted AIO board, camera, and small hardware. |
| `renders/lr-spec-card.svg` | `d7a87803ce58f4c56358acd310473d62903b9c5efa80b19d0beb452df606aa18` | 10,005 | 1200×630 vector (SVG) | Bungah M35-LR vector spec card: 236 g AUW target, 24–28 min outdoor est (unbuilt) · 33 min calm-air cruise, 3×18650 cell-spine pack, $749 target build (indicative), 39.4 mm narrow waist, four engineering callouts, plan view, propulsion line "1404 3600 KV · 5×2 bi-blade · 3S 18650 (3000 mAh) · 25 A AIO · 236 g target", and the Bungah Open Hardware lockup. |
| `02-airframe/cad/m35-lr-5.0.stl` | `1d4e14f0093165860ab3cb12d404bda7cf493edb337bc7d4d97b6f6825e4ec3f` | 432,884 | Binary STL, 8,656 triangles | Watertight 5.0-inch Bungah M35-LR PA-CF structural chassis STL (8,656 triangles, 23.85 cm³, 26.23 g predicted mass at 1.10 g/cm³). |
| `02-airframe/cad/m35-lr.scad` | `585e0f38b8702c0efcf487a082ef3aa19de0690286e2eb175856bb60c9472ada` | 23,133 | OpenSCAD source | Parametric M35-LR cell-spine frame, 4.5 / 5.0 / 5.5-inch variants. SPDX-License-Identifier: CERN-OHL-S-2.0. |
| `02-airframe/cad/m35-lr-tpu.scad` | `a49e5cb95964097ab0370bfaa7f34d8b73b706f554e4dba218331068c47bf2b0` | 4,706 | OpenSCAD source | M35-LR TPU parts (end caps, collar pads, camera yoke, GNSS mast, landing skids). SPDX-License-Identifier: CERN-OHL-S-2.0. |
| `02-airframe/lr-mass.md` | `49544fe657fc91f7c3b96f63d4b55536393ee02db473cdadfb4b2dc22d7968e1` | 5,467 | Markdown | M35-LR mass, STL volume and CG verification; 236.20 g AUW target; endurance "24–28 min outdoor (est) · 33 min cruise target (unbuilt)" marked SPECULATION until flight-logged. |

## Single-Line Manifest Entries

- `renders/lr-hero.png` · `35d560c660be755da81493c16b795bc6d5b8a4dddc40e4602f3d33f05c07d1dc` · 513612 bytes · 1280×720 · CONCEPT RENDER · UNBUILT, dark studio three-quarter front.
- `renders/lr-hero-mobile.png` · `a0b56204fd61c5306a43c41ddb8bd59dc5fe068eb865e1858c027f3a8e036e4f` · 505314 bytes · 900×1100 · CONCEPT RENDER · UNBUILT, portrait crop for ≤ 640 px.
- `renders/lr-side-ortho.png` · `1210d2f3f3db667e823cdea4d1aa843c8ff82fa4f1aa22a0597bedda59948417` · 113399 bytes · 2000×1400 · side elevation, 24–28 min outdoor (est) · 33 min cruise target (unbuilt).
- `renders/lr-top.png` · `fb4ef3d0590ad29eb83fbfe9b3bcaf685e934c287f07620c951a173ae32be1f1` · 84807 bytes · 2000×1400 · top plan, nose up.
- `renders/lr-tail-detail.png` · `ee118ff254bb9945f34fb79f2a9a92e99d0a2f7027f756896addd44d2ecffcd1` · 163445 bytes · 2000×1400 · rear cell ends and balance port, 39.4 mm waist.
- `renders/lr-exploded.png` · `72c35a8f0367e4e67ef0b2c610ac77fb13ccecdea442e757b1eaec0532bc28cf` · 227205 bytes · 2000×1400 · exploded assembly, transparent background.
- `renders/lr-spec-card.svg` · `d7a87803ce58f4c56358acd310473d62903b9c5efa80b19d0beb452df606aa18` · 10005 bytes · 1200×630 · spec card, 24–28 min outdoor est · 33 min calm-air cruise, 39.4 mm waist, 1404 3600 KV.
- `02-airframe/cad/m35-lr-5.0.stl` · `1d4e14f0093165860ab3cb12d404bda7cf493edb337bc7d4d97b6f6825e4ec3f` · 432884 bytes · 8656 tris · binary · watertight frame STL.
- `02-airframe/cad/m35-lr.scad` · `585e0f38b8702c0efcf487a082ef3aa19de0690286e2eb175856bb60c9472ada` · 23133 bytes · parametric OpenSCAD, CERN-OHL-S-2.0.
- `02-airframe/cad/m35-lr-tpu.scad` · `a49e5cb95964097ab0370bfaa7f34d8b73b706f554e4dba218331068c47bf2b0` · 4706 bytes · TPU parts OpenSCAD, CERN-OHL-S-2.0.
- `02-airframe/lr-mass.md` · `49544fe657fc91f7c3b96f63d4b55536393ee02db473cdadfb4b2dc22d7968e1` · 5467 bytes · mass and CG verification.

Licenses: hardware CAD and STL under CERN-OHL-S-2.0 (`LICENSE-CERN-OHL-S-2.0.txt`); documentation under CC-BY-SA-4.0 (`LICENSE-CC-BY-SA-4.0.txt`).
