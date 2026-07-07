# M11 symbol backlog — ISO 14617-2 mapping

Reference mapping of the 23 M11-relevant HVAC component names (9 already
implemented in `hvactikz-ventilation.code.tex`, 14 planned per
`CHANGELOG.md`) against ISO 14617-2:2025 ("Graphical symbols for diagrams —
Part 2: Graphical symbols"). Produced by systematic page-by-page inspection
of the standard (2026-07-04).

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
| 12 | hvac fire damper | ❌ | 6.2.3.5 (approx.) | GSD X2155 | 50 | No dedicated fire/smoke damper entry. Closest proxy: standard damper symbol (#11) with a general "safety function" ×-tick added on the blade line. Flag as approximation if used. |
| 13 | hvac vav | ❌ | — | — | — | No ISO equivalent found anywhere in the document (checked variable-gear, variable-flow-sensor, and variable-leak-valve entries — none relate to air terminals). Needs a compositional symbol (e.g. damper + actuator box in a duct segment), not a single ISO citation. |
| 14 | hvac heat pump | ✅ | 17.4.1.1 / 17.4.3.1 | GSD 2551 / X2551 | 115 | Small square box containing "θ" followed by an upward arrow (↑). Refrigerator/freezer uses θ↓; reversible unit uses θ↕. |
| 15 | hvac boiler | ✅ | 17.1.1.1 (basic) / 17.1.3.1 (fired) | GSD 2531 / X2531 | 110–111 | Upright rectangular box (pressure-vessel shell) containing one apex-up triangle (~1/3 box height, centered) — ISO's standard "fired type" mark, reused for fired heaters/columns/boilers alike. Avoid the more composite "boiler with super-heater" (17.1.3.4). |
| 16 | hvac buffer tank | 🟡 | 13.1.1.2 (flat) / 13.1.1.3 (dished) | GSD 2061 / 2062 | 86 | No dedicated "buffer tank" name exists. Flat-end: plain rectangle. Dished-end (more vessel-like): elongated shape with convex-arc end caps. Draw upright for a vertical buffer tank. |
| 17 | hvac pump | ✅ implemented | 8.1.1.1 (basic) / 8.1.3.6 (wet-rotor) | GSD 2301 / X2311 | 62, 53 | **Implemented (2026-07-07)**: basic form — open circle bisected by a vertical dashed centerline (shaft axis), pipe through center horizontally. Wet-rotor variant (circled "M" above, connected by a short stem) not drawn. Filed under `hvactikz-heating.code.tex` (hydronic circulation pump), matching the original package's own "Heating shapes" grouping. |
| 18 | hvac mixing valve | 🟡 | 6.1.1.3 (basic) / 6.1.3.1.2 (actuated) | GSD 2103 / X2102 | 29, 32 | No entry literally named "mixing valve" — correct generic term is "three-way valve". Two apex-to-apex triangles (bowtie) with a short vertical stub from the junction point (third port). Actuated version adds a stem + shallow dome (diaphragm actuator) above. |
| 19 | hvac shutoff valve | ✅ | 6.1.1.1 | GSD 2101 | 29, 44 (Table 34 "Shut-off valves") | Two triangles touching apex-to-apex (bowtie/hourglass), inline in the pipe, bases flush against the pipe walls. The single most universal valve symbol in the standard. |
| 20 | hvac radiator | ✅ implemented | 4.6.3.3 | GSD X349 | 26 | **Implemented (2026-07-06)**: no standalone radiator pictogram exists; ISO reuses the generic coil (#6) fed by a twin dashed supply/return pipe pair into a small box. No θ-arrow (unlike heater/cooler) — the twin-pipe connection itself is the distinguishing feature. |
| 21 | hvac heat meter | ❌ | 19.3.1.3 (approx.) | GSD 834 | 129 | No dedicated heat/energy meter entry in this Part. Closest analogy: generic "integrating (measuring) instrument" — small box with an overlapping smaller rectangle at the upper-left corner (double-frame = totalizing), containing a placeholder unit symbol (ISO's own example uses "m³"; substitute "kWh"/"GJ" by analogy). Flag as approximation. |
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
