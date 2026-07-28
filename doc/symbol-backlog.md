> **Superseded (2026-07-27):** the package's active design reference is now
> `symbol-backlog-w6-samson.md` (W6 / SAMSON, matching real plant schematics
> more closely than ISO 14617-2 in practice). This document is kept for
> historical traceability only — do not use it to implement or review new
> shapes.

# M11 symbol backlog — ISO 14617-2 mapping (+ supplementary norm research)

Reference mapping of the 23 M11-relevant HVAC component names against ISO
14617-2:2025 ("Graphical symbols for diagrams — Part 2: Graphical symbols").
Produced by systematic page-by-page inspection of the standard (2026-07-04).
Five names have no ISO 14617-2 entry at all; for those, see the DIN
EN 12792 / other-standards research note at the bottom of this file
(2026-07-18) — all 23 are now implemented.

**Key finding:** ISO 14617-2 builds symbols compositionally from a small set
of basic shapes plus supplementary marks. Several of these 23 names do not
have a dedicated pictogram — they share a generic building block with other
devices, or have no equivalent in this Part at all. Redraw from the
construction description below, not from the PDF artwork (see
`CONTRIBUTING.md`).

Status legend: ✅ direct match · 🟡 generic/shared building block · ❌ no ISO
equivalent (needs a compositional or analogous symbol, flagged as
approximate).

| # | Component | Status | Entry No. | GSD | Page | Construction |
|---|---|---|---|---|---|---|
| 1 | hvac filter | 🟡 | 10.1.2.1 / 10.1.3.1.1 | GSD 2602 / X2601 | 72–73 | Box with a horizontal line crossing full width at mid-height, short perpendicular tick marks where it meets the side walls. Alternative "cartridge" look: box containing an inverted-U cartridge outline (10.1.3.1.3, GSD X2606). |
| 2 | hvac moisture remover | ✅ | 11.1.2.7 | GSD 4131 | 68 | Rectangle (vessel/column) with dashed lines top/bottom, filled mid-band with a cross-hatch/diamond mesh pattern (wire-mesh demister pad). |
| 3 | hvac silencer | ✅ | 5.6.1.2 | GSD 2033 | 36 | Rectangle inline with dashed pipe on both sides; two short vertical dashed segments inside at ~1/3 and ~2/3 width, not touching top/bottom (perforated baffles). |
| 4 | hvac muffler | removed | — | — | — | No separate ISO entry exists; "muffler" does not appear in the standard's index. **Decision (2026-07-06): removed** — `hvac silencer` is the only silencer/muffler shape going forward. |
| 5 | hvac heat exchanger | ✅ implemented | 9.1.3.1 | GSD X2501 | 66–67 | **Implemented (2026-07-06)**: the plain generic coil (`\hvactikz@coilpath`, shared with heater/cooler/radiator) in a box, undecorated. Matches ISO's own basic symbol example exactly (this entry literally is GSD 2501 in a box). Superseded the original non-ISO X-cross design. |
| 6 | hvac heater | ✅ implemented | 9.1.1.1 + θ-arrow by analogy (R895 / 17.4.1.1) | GSD 2501 | 66 | **Implemented (2026-07-06)**: generic coil + small θ↑ arrow (not normative for 9.1.1.1 itself — Table 55 has no R-code and "no supplementary symbols" — but consistent with R895's θ convention used normatively for `hvac heat pump`, see decision below). |
| 7 | hvac fan | ✅ | 8.1.2.8 / 8.1.3.5 | GSD 4112 / X4112 | 51, 53 | Circle containing a 3-bladed propeller mark (short curved strokes from center). Full example adds horizontal in/out flow arrows through the circle's center. |
| 8 | hvac flexible | ✅ | 5.1.2.6 | GSD 444 | 29 | A single sine-wave squiggle (one full cycle) inline in an otherwise straight pipe/duct line; dashed straight line continues on both sides. |
| 9 | hvac cooler | ✅ implemented | 9.1.1.1 + θ-arrow by analogy | GSD 2501 | 66 | **Implemented (2026-07-06)**: generic coil (same building block as heater) + small θ↓ arrow, mirroring `hvac heater`. |
| 10 | hvac humidifier | ✅ | 9.1.3.6 | GSD X2503 | 68 | Dashed stub entering top of horizontal pipeline, terminating in a small solid downward triangle with an arrow (spray/injection symbol) where it meets the duct. |
| 11 | hvac damper | ✅ | 6.2.1.1 (basic) / 6.2.3.1 (multi-leaf) | GSD 2151 / X2151 | 49 | Box (duct cross-section, dashed stubs left/right) containing two parallel ~45° diagonal lines each with a small open circle (pivot) at one end. Simpler single-blade version: one diagonal + one pivot circle. |
| 12 | hvac fire damper | ✅ implemented | — (see DIN EN 12792 research below) | — | — | **Implemented (2026-07-18)**: no ISO 14617-2 entry exists. Duct box with a single diagonal blade crossed by two short hatch ticks (fire-resistance rating mark), distinguishing it from `hvac damper`'s two parallel pivoting blades — see DIN EN 12792 research note below. |
| 13 | hvac vav | ✅ implemented | — (see DIN EN 12792 research below) | — | — | **Implemented (2026-07-18)**: no ISO 14617-2 entry exists. Duct box with a symmetric V-shaped taper (variable flow restriction), distinguishing it from `hvac damper` and `hvac shutoff valve` — see DIN EN 12792 research note below. |
| 14 | hvac heat pump | ✅ | 17.4.1.1 / 17.4.3.1 | GSD 2551 / X2551 | 115 | Small square box containing "θ" followed by an upward arrow (↑). Refrigerator/freezer uses θ↓; reversible unit uses θ↕. |
| 15 | hvac boiler | ✅ | 17.1.1.1 (basic) / 17.1.3.1 (fired) | GSD 2531 / X2531 | 110–111 | Upright rectangular box (pressure-vessel shell) containing one apex-up triangle (~1/3 box height, centered) — ISO's standard "fired type" mark, reused for fired heaters/columns/boilers alike. Avoid the more composite "boiler with super-heater" (17.1.3.4). |
| 16 | hvac buffer tank | ✅ implemented | 13.1.1.2 (flat) / 13.1.1.3 (dished) | GSD 2061 / 2062 | 86 | **Implemented (2026-07-18)**: no dedicated "buffer tank" name exists. Drawn as a vertical vessel with a rounded/domed top and flat bottom (the flat-end reading of 13.1.1.2, single rounded end rather than the fully dished 13.1.1.3) — distinguishes it from `hvac expansion vessel` (rounded top AND bottom, plus diaphragm mark). Corroborated by an independent generic-vessel symbol explicitly listing "Pufferspeicher" as a use case — see research note below. |
| 17 | hvac pump | ✅ implemented | 8.1.1.1 (basic) / 8.1.3.6 (wet-rotor) | GSD 2301 / X2311 | 62, 53 | **Implemented (2026-07-07)**: basic form — open circle bisected by a vertical dashed centerline (shaft axis), pipe through center horizontally. Wet-rotor variant (circled "M" above, connected by a short stem) not drawn. Filed under `hvactikz-heating.code.tex` (hydronic circulation pump), matching the original package's own "Heating shapes" grouping. |
| 18 | hvac mixing valve | ✅ implemented | 6.1.1.3 (basic) / 6.1.3.1.2 (actuated) | GSD 2103 / X2102 | 29, 32 | **Implemented (2026-07-18)**: no entry literally named "mixing valve" — correct generic term is "three-way valve". Two apex-to-apex triangles (bowtie, same base building block as `hvac shutoff valve`) with a short vertical stub from the junction point (third port). Actuated version (stem + shallow dome) not drawn. Corroborated by an independent DIN EN 12792-style symbol overview showing an equivalent three-way-valve pictogram — see research note below. |
| 19 | hvac shutoff valve | ✅ | 6.1.1.1 | GSD 2101 | 29, 44 (Table 34 "Shut-off valves") | Two triangles touching apex-to-apex (bowtie/hourglass), inline in the pipe, bases flush against the pipe walls. The single most universal valve symbol in the standard. |
| 20 | hvac radiator | ✅ implemented | 4.6.3.3 | GSD X349 | 26 | **Implemented (2026-07-06)**: no standalone radiator pictogram exists; ISO reuses the generic coil (#6) fed by a twin dashed supply/return pipe pair into a small box. No θ-arrow (unlike heater/cooler) — the twin-pipe connection itself is the distinguishing feature. |
| 21 | hvac heat meter | ✅ implemented | 19.3.1.3 (approx.) | GSD 834 | 129 | **Implemented (2026-07-18)**: no dedicated heat/energy meter entry in ISO 14617-2. Drawn as ISO's generic "integrating (measuring) instrument": small box with an overlapping smaller rectangle at the upper-left corner (double-frame = totalizing). Confirmed as the correct approximation (no single-node pictogram exists anywhere) by two further independent sources — see research note below. |
| 22 | hvac expansion vessel | ✅ | 13.3.1.1 (basic) / 13.3.3.1 (diaphragm) | GSD 4218 / X2072 | 88 | Vertical "stadium" shape (rectangle with semicircular caps top and bottom). Horizontal line at mid-height with a small downward triangle centered on it (gas-loaded/spring mark) — diaphragm separating gas cushion above from liquid below. |
| 23 | duct/pipeline conventions | ✅ | 5.2.3.1 (T-joint), 5.2.3.3 (cross), 5.4.1.1 (n branches), 5.4.1.2 (single/double-line transition) | GSD X504, X506, 601, 602 | 19–22 | T-joint: perpendicular stem to a filled dot on the main line. Cross: two lines through one filled dot. n identical branches: "//" tick marks labelled "n". Single/double-line transition: short perpendicular stroke where a duct's schematic switches between centerline and true-scale double-line representation — HVAC's characteristic double-line duct is a drafting convention, not a separate catalogued symbol. |

## Decisions (2026-07-06)

1. **`hvac muffler`**: removed. No ISO distinction from silencer exists; `hvac silencer` is the only shape going forward.
2. **Heater/cooler/radiator/heat exchanger** coil symbols: confirmed fundamentally identical in ISO. User asked to check Annex A / **Table A.1** (application rules) for whether a supplementary mark is sanctioned to indicate e.g. temperature reduction — see investigation below.
3. **VAV, fire damper, heat meter**: deferred, not in the current sprint.

### Investigation: Table A.1 application rules for temperature-indicating modifiers

Read Annex A / Table A.1 in full (ISO 14617-2, pp.129–135, all ~90 R-codes).
Finding: **no R-code applies to the "Heating or cooling coil" entry
(9.1.1.1, GSD 2501)** — Table 55 lists no R-code reference for it, and
"9.1.2 Supplementary symbols" explicitly states "No supplementary
symbols." There is no normatively sanctioned way to add a directional
mark to this specific symbol.

However, the standard does use an identical *pattern* elsewhere,
normatively: **R895** (for control-function symbols) says "the asterisk
shall be replaced with the letter symbol for the quantity being
controlled, for example θ for temperature" — and **Entry 17.4.1.1 "Heat
pump, refrigerator or freezer" (GSD 2551)** uses exactly this convention:
θ↑ for the heat-pump direction, θ↓ for refrigerator/freezer, θ↕ for a
reversible unit (already implemented as `hvac heat pump`).

**Decision (2026-07-06)**: apply the same θ-arrow convention to `hvac
heater` (θ↑) and `hvac cooler` (θ↓, new shape) by analogy — not normative
for entry 9.1.1.1 itself, but consistent with how ISO already uses this
exact convention elsewhere in the same document. `hvac heat exchanger`
and `hvac radiator` keep the plain, undecorated coil (no directional
bias for a heat exchanger; the radiator is distinguished by its twin-pipe
connection instead of a label). `hvac heat exchanger` was also redrawn
to use the shared coil (previously an unrelated X-cross, invented before
the ISO alignment work) since ISO's own "Heat exchanger, condenser"
symbol example (9.1.3.1, GSD X2501) is literally this same coil in a box.

## Research: other German/international norms for the 5 ISO-less symbols (2026-07-18)

ISO 14617-2 has no entry for `hvac vav`, `hvac fire damper`, `hvac mixing
valve`, `hvac heat meter`, or `hvac buffer tank`. User asked whether other
German or international standards define these instead, with two fallback
working documents as a backstop:
`/Users/phil/Daten/Literatur/Normen_Richtlinien/Sonstige/samsongroup-symbole-regelungstechnik.pdf`
(SAMSON AG, "Teil 1: Grundlagen" only — no component pictograms, the
relevant "Teil 3: Stellventile" was not available) and
`.../W6_Graphische_Darstellung_von_Anlagen_der_technischen_Gebaeudeausruestung.pdf`
("Werksnorm 6" of Flughafen Leipzig/Halle, "angelehnt an DIN EN 13779" /
"DIN EN ISO 10268" — a company-internal but norm-aligned document, 46
pages, fully read).

**DIN EN 12792** ("Ventilation for buildings — Symbols, terminology and
graphical symbols", formerly DIN 1946-1, still current — normatively
referenced by DIN EN 16798-3) turns out to define dedicated symbols for
two of the five: **volume flow controller** (the `hvac vav` analogue) and
**fire damper**. Verified visually against a public EN-13779-aligned CAD
symbol chart (A. Jahnke, "Symbolübersicht RLT EN13799", 3-page sPlan
drawing): Brandschutzklappe = box with a diagonal blade crossed by hatch
ticks; Volumenstromregler = box with a V-shaped taper. The same chart also
shows a three-way/mixing-valve pictogram (bowtie + X-cross overlay),
corroborating (with a different visual detail) the ISO-based bowtie+stub
approach already planned for `hvac mixing valve`.

For the remaining two, every source checked (ISO Annex A, DIN 19227
Teil 1+2 "MSR"-symbols, and W6 itself) independently converges on the same
non-pictogram answer:
- **`hvac heat meter`**: no standard defines a single-node symbol. W6
  shows it as a composite measuring-circle diagram (two temperature-sensor
  circles + one flow circle + tag letters, per DIN 19227) rather than an
  icon — confirming the ISO Annex A "integrating instrument" approximation
  used here is the right level of fidelity for a single-node shape.
- **`hvac buffer tank`**: no standard defines a dedicated pictogram either.
  W6 uses a generic "Behälter" vessel (rounded top, flat bottom) and
  explicitly lists "Pufferspeicher" as an example use — matching the
  flat-bottom reading of ISO's 13.1.1.2 already chosen here.

Other norms checked with no further contribution to these 5 symbols:
DIN EN 1861 (refrigeration/heat-pump flow diagrams, complements ISO 14617
but adds nothing new here), VDI 3814 (building-automation function plans,
no physical component pictograms).

All 5 symbols implemented 2026-07-18 based on the above. While
implementing `hvac heat meter`, found and fixed a new variant of the
PGF scratch-register clobbering bug already documented in `hvactikz.sty`:
`\pgfpathrectanglecorners` also clobbers `\pgf@xa`/`\pgf@ya` (it resolves
its first corner argument by writing the result into those registers
before resolving the second), so calling it twice in one shape with
corner arguments that reference `\pgf@xa`/`\pgf@xc` silently corrupts the
second rectangle — both were drawn far outside the node until fixed by
switching to the package-private `\hvactikz@xa` etc. registers.
