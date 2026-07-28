# M11 symbol backlog — W6 / SAMSON mapping (supersedes ISO 14617-2 mapping)

**Decision (2026-07-27):** switch the package's visual language from ISO
14617-2 (see `symbol-backlog.md`) to the two references actually used in
real plant schematics: **W6** ("Werksnorm 6: Graphische Darstellung von
Anlagen der technischen Gebäudeausrüstung", Flughafen Leipzig/Halle,
Stand 11.03.1997, 46 pp., angelehnt an DIN EN 13779 / DIN EN ISO 10268) and
**SAMSON AG "Begriffe und Symbole der Regelungstechnik", Teil 1: Grundlagen**
(SAMSON AG, 00/07, based on DIN 19226/19227/19221). Both fully read
page-by-page (W6: pp. 1–30 of 46, covering RLT chapter 1, EMSR chapter 2,
and Heizungstechnik chapter 3, the chapters relevant to this package's
scope; SAMSON: pp. 1–21 of 28, covering all pictogram content).

Same redraw principle as before applies (see `CONTRIBUTING.md`): construction
is described here in prose from what was visually observed in the source
PDFs, to be **redrawn from the functional description, not traced**. Both
source documents are third-party copyrighted works (a company-internal
Werksnorm and a SAMSON AG technical bulletin) — only the underlying
pictogram *idea* is reused.

**Update (2026-07-27, same day):** user supplied the exact CAD-name set they
expect the package to cover, sourced directly from W6's own "CAD-Name"
column. This is a significant scope correction/expansion over the first
pass below:

- **Correction**: `hvac shutoff valve` was wrongly mapped to the bowtie
  (90X01000, "Ventil bzw. Armaturen allgemein"). The user's list assigns
  shutoff valve to **90K01000 / 90K01050** ("Absperrklappe" — butterfly-
  damper pictogram: box + diagonal + filled pivot dot), a visually
  different device. See Part C.
- **Expansion**: several component families are now expected as **multiple
  named variants**, not one generic shape each — heater (4 variants),
  cooler (3), WRG/heat-exchanger (3), humidifier (7), and the damper/
  volume-flow-controller family (~20 variants across `20K01010`–`20X01230`).
  This reverses Decision #4 of the first pass ("sub-variants out of scope") —
  see the **Part E: open architecture question** below, not yet resolved.
- **Addition**: duct/pipe line styles with the Luftart / Leitungsart colour
  coding from W6 Tabelle 1.3 (RLT) and Tabelle 3.3 (Heizung) are now in
  scope, belonging in `hvactikz-ducts.code.tex` rather than as node shapes.

Status legend: 🔄 redesign (visual language changes) · ✅ already aligned
(no change needed) · 🆕 new shape (no prior equivalent in the package) ·
❓ no source found (kept as-is) · ⚠ uncertain reading, re-verify against the
PDF before implementing.

## Part A — RLT-Anlagen (ventilation), single-variant shapes

| # | Shape | Status | CAD-Name | Construction (own words) |
|---|---|---|---|---|
| 1 | `hvac filter` | 🔄 | 20F01000 "Filter; allgemein" | Rectangle with a single diagonal line corner-to-corner (bottom-left → top-right). No zig-zag, no crosshatch — much plainer than the ISO reading. |
| 2 | `hvac moisture remover` | 🔄 | 20T01000 "Tropfenabscheider" | Rectangle containing one centred vertical **dashed** arrow pointing down (droplet separator). |
| 3 | `hvac silencer` | 🔄 | 20A01000 "Schalldämpfer" | Rectangle with an internal baffle: a diagonal stroke from the top edge down to a vertical divider at mid-width, both terminating before the bottom edge — an asymmetric flag-like baffle profile, not symmetric slots. |
| 8 | `hvac flexible` | ❓ | — | No entry found in W6 chapter 1 (pp. 3–11) or SAMSON. Keep the existing ISO-era sine-wave construction. |
| 18 | `hvac heat pump` | ❓ | — (closest relative: 20V03015 "Kältemittel-Verdichter", circle+asterisk, not heat-pump-specific) | No direct match; keep existing θ-circle+arrow construction. |

## Part B — RLT-Anlagen, variant families (multiple named shapes each)

Each row below is one CAD-catalogued pictogram; a family shares a common
base mark plus small distinguishing marks, per W6's own compositional
convention. Proposed shape names are placeholders pending the naming
decision in Part E.

### Fan (`hvac fan`)

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `0V03000` | Ventilator bzw. Verdichter; allgemein | Bare circle (no bounding box) containing a single diagonal chord bottom-left → top-right. |
| `20V03001` | Ventilator bzw. Verdichter mit Gehäuse | Same circle+diagonal, now drawn centred inside a visibly larger rectangular housing box. |

Current implementation always draws a bounding rectangle (the node's own
box) — the *un-housed* `0V03000` variant needs a shape that draws no
rectangle at all, only the circle.

### WRG / Wärmetauscher (`hvac heat exchanger`)

Shared base: rectangle + full X (both diagonals crossed).

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `20W07000` | WRG; Kühler bzw. Erhitzer; Luft/Wasser (z. B. Kreislaufverbundsystem) | Box + X-cross, plus a smaller inset rectangle overlapping the X near centre (nested-box mark). |
| `20W07020` | WRG; Kühler bzw. Erhitzer; Luft/Dampf | Box + X-cross + horizontal hatch lines at the bottom edge (the same steam marker used on the heater/cooler Dampf variants below). |
| `20W07030` | WRG; Luft/Luft (z. B. Kreuzstromwärmeübertrager) | ✅ Re-verified against p. 5 (2026-07-27): confirmed genuinely identical construction to `20W07000` (box + X-cross + inset box) — no extra mark distinguishes them in the source. Implement both from the same shape body; disambiguation is by label/context only, consistent with the pattern already noted for the Heizungstechnik plate-exchanger row in Part D. |

Not requested by the user but present in the same W6 table row group:
`20W07040` "Wärme- und Feuchterückgewinnung (z. B. Wärmerad)" — box + X-cross
+ an additional diagonal overlay, distinguishing a rotary wheel exchanger.
Flagged here for completeness, not yet in scope.

### Cooler (`hvac cooler`)

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `20W04010` | Luftkühler; Luft/Wasser | Box + X-cross (both diagonals). |
| `20W04030` | Luftkühler; Luft/Dampf | Box + X-cross + horizontal hatch lines at the bottom (steam marker). |
| `20W01020` | Elektro-Luftkühler (Peltierkühler) | Box + single diagonal + a small lightning-bolt zigzag mark (the same electric-device marker used on `20F02021` Elektrofilter). |

### Heater (`hvac heater`)

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `20W01010` | Lufterwärmer; Luft/Wasser | Box + single diagonal (bottom-left → top-right) — same base mark as `hvac filter`. |
| `20W01030` | Lufterwärmer; Luft/Dampf | Box + single diagonal + horizontal hatch lines at the bottom (steam marker). |
| `20W04020` | Elektro-Lufterwärmer | ✅ Re-verified against p. 4 (2026-07-27): confirmed box + full X-cross, no lightning bolt. Not a misread — the CAD-name prefix itself corroborates it: `20W04020` groups with the `W04` (X-cross) cooler family, while `20W01020` Elektro-Luftkühler groups with the `W01` (single-diagonal) heater family. W6 apparently swaps the electric variants' marks between the heater/cooler families (heater-electric reads visually like the water/steam *cooler* mark, and vice versa) — an intentional cross-convention, not noise. |
| `20W01040` | Lufterwärmer, direkt befeuchtet | Box + single diagonal + small chevron/triangle marks near the top edge (spray marks, direct humidification). |

### Humidifier (`hvac humidifier`)

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `20B01020` | Umlaufsprühbefeuchter | Box containing the letter "f". |
| `20B11011` | Durchlaufsprühbefeuchter | Box with "f" + a small circle at the bottom edge (drain). |
| `20B01030` | Dampfbefeuchter | Box with three short horizontal lines stacked at mid-height (≡, steam grid/lance). |
| `20B11032` | Dampfbefeuchter mit Fremddampf | Box with the ≡ mark + a small circled-glyph below it (external steam supply valve indicator). |
| `20B01060` | Durchlaufrieselbefeuchter | Box with a downward arrow crossing a horizontal line (once-through wetted media). |
| `20B01061` | Umlaufrieselbefeuchter | Box with a downward arrow + a small circle at the bottom (recirculating, pump/drain mark). |
| `20B01080` | Zentrifugalbefeuchter | Box with a small circle near the top-left corner (rotating atomizer disk). |

### Damper / Volumenstromregler (`hvac damper`, `hvac vav`, `hvac fire damper`)

The full requested range is `20K01010`–`20X01230`, spanning three visually
distinct sub-families:

**Simple/blade dampers** (single or multi-blade, box + diagonal base):

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `20K01010` | Luftklappe; allgemein | Box + single diagonal blade. |
| `20K01020` | Luftdichte Klappe | Box + single diagonal, drawn as a heavier/doubled stroke (airtight variant). |
| `20Y01011` | Brandschutzklappe mit Feuerwiderstandsklasse | Box + diagonal + "K?" text placeholder for the fire-resistance class. |
| `20Y01020` | Rauchschutzklappe | Box + diagonal, same family styling as the fire damper but without the "K?" class label. |
| `20K03010` | Gliederklappe; gleichläufig | ⚠ Re-verified against p. 7 (2026-07-27), still not fully certain at this resolution: reads as box + a vertical hinge/pivot-post line near one edge + a single diagonal blade stroke — not the 3–4 parallel lines originally guessed. `gegenläufig` below looks like the same construction mirrored/angled differently. Treat both as "box + hinge-post line + one diagonal stroke," direction distinguishing the two, and refine visually once drawn if it reads wrong. |
| `20F03020` | Gliederklappe; gegenläufig | Same construction as `20K03010` above, diagonal stroke angled/positioned to read as counter-rotating relative to the hinge post. |
| `20R01000` | Rückschlagklappe | ⚠ Re-verified against p. 7: no filled dot visible in the RLT-chapter version — reads as plain box + diagonal, close to `hvac damper`'s base mark, unlike the Heizungstechnik-chapter `90R03000` which does use a filled pivot dot. Possibly disambiguated only by a small arrow/context in real drawings; treat as box + diagonal + small arrow tick pending closer visual confirmation once drawn. |
| `20R01010` | Überströmklappe | Box + diagonal + a small arrow/tick mark near one end indicating the one-way bias. |
| `20K01030` | Umschaltklappe | ✅ Re-verified against p. 7 (2026-07-27): confirmed — rendered as a bare letter "k" in the symbol column, no box/pictogram at all. This is an inline label convention, not a discrete component shape. **Decision: no `hvac` shape for this entry** — out of scope, a plain node label is sufficient if ever needed. |

**Volumenstromregler** (compositional: base throttle mark + optional
pressure-independence mark + optional actuator mark):

| CAD-Name | Bezeichnung | Base | + Pressure mark | + Actuator mark |
|---|---|---|---|---|
| `20X01000` | allgemein | two near-parallel diagonal strokes | — | — |
| `20X01300` | ohne Vordruckausgleich | base + small arrow/tick accent | — | — |
| `20X01310` | ohne Vordruckausgleich, ohne Hilfsenergie | base | — | small bracket/flag mark ("⊢"-like) |
| `20X01320` | ohne Vordruckausgleich, mit elektrischer Hilfsenergie | base | — | small circle-with-line |
| `20X01330` | ohne Vordruckausgleich, mit pneumatischer Hilfsenergie | base | — | small plain circle |
| `20X01100` | Konstant, mit Vordruckausgleich | base | "=" | — |
| `20X01110` | Konstant, ohne Hilfsenergie | base | (bracket/flag mark stands in for "=" here — see note) | small bracket/flag mark ("⊢"-like) |
| `20X01120` | Konstant, mit elektrischer Hilfsenergie | base | "=" | circle-with-line |
| `20X01200` | Variabel, mit Vordruckausgleich | base | "≠" | — |
| `20X01210` | Variabel, ohne Hilfsenergie | base | "≠" | — (no extra actuator mark) |
| `20X01220` | Variabel, mit elektrischer Hilfsenergie | base | "≠" | circle-with-line |
| `20X01230` | Variabel, mit pneumatischer Hilfsenergie | base | "≠" | plain circle |

Re-verified against pp. 7–8 (2026-07-27): confirms the base
throttle/pressure/actuator composition above. One asymmetry observed in the
source itself (not a misreading artifact): the "ohne Hilfsenergie" mark
is a small bracket/flag glyph (distinct from the electric circle-with-line
and pneumatic plain-circle marks) for the **Konstant** sub-family
(`20X01110`, appears to replace the "=" mark rather than sit alongside it),
but the **Variabel** "ohne Hilfsenergie" variant (`20X01210`) shows no
extra mark at all beyond "≠". Implement as-observed rather than forcing
symmetry — norms are not always internally consistent, and this is a minor
detail: refine visually once drawn if it reads ambiguously.

This family strongly suggests a **parameterized construction** (one shape
+ style keys for `vordruckausgleich={none,konstant,variabel}` and
`hilfsenergie={none,selfacting,electric,pneumatic}`) rather than 12 separate
`\pgfdeclareshape` blocks — confirmed as the chosen architecture, see
Part F.

## Part C — Leitungen und Farbcodierung (W6 Tabelle 1.3, RLT)

Belongs in `hvactikz-ducts.code.tex` as named line/pipe styles (colour +
dash pattern), not as node shapes:

| Luftart | Kurzzeichen | Strichart | Farbe |
|---|---|---|---|
| Außenluft | AU | Strich-Punkt | grün (dunkel) |
| vorbehandelte Außenluft | VAU | Strich-Punkt | grün (hell) |
| Fortluft | FO | verdeckt (gestrichelt) | gelb |
| nachbehandelte Fortluft | NFO | verdeckt (gestrichelt) | gelb |
| Abluft | AB | Mitte (Strich-Punkt-artig) | magenta (pink) |
| nachbehandelte Abluft | NAB | Mitte | magenta (pink) |
| Umluft | UM | getrennt (gestrichelt) | violett |
| Mischluft | MI | Rand (gestrichelt) | orange |
| Zuluft, unbehandelt | ZU | Voll (durchgezogen) | gelbgrün |
| 1./2./3./4. thermodynamische Luftbehandlungsfunktion | — | — | rot / blau / cyan / violett (successive treatment stages of the same air stream) |

## Part D — Heizungsanlagen (heating)

| # | Shape | Status | CAD-Name(s) | Construction (own words) |
|---|---|---|---|---|
| 19 | `hvac boiler` | ❓ | — | No entry in either W6 chapter read; keep existing construction. |
| 16 | `hvac buffer tank` | ✅ | `90B01030` "Behälter" | Already correct: vertical vessel, rounded top, flat bottom. No change. |
| 🆕 | `hvac buffer tank` (mit Wärmetauscher variant) | 🆕 | `90B01030` + `11W02011` | Composite: the buffer-tank vessel outline (as above) with the "Wärmetauscher in Behältern" mark (`11W02011`, read as a large Σ/zigzag glyph, p. 27) placed inside it — an internal coil inside the vessel. Needs a second shape name or a boolean style key on `hvac buffer tank` (e.g. `internal heat exchanger=true`). |
| 🆕 | `hvac heat exchanger` (Heizungstechnik variant) | 🆕 | `11W02021` "Wärmeübertrager Flüssigkeit/Flüssigkeit (Plattenwärmeübertrager)" | Box + single diagonal — note this is visually the same base mark as `hvac filter`/`hvac heater` (#1/#5, RLT chapter). W6 reuses a small set of base marks (plain diagonal, X-cross, filled dot, hatch lines) across *both* the RLT and Heizungstechnik chapters; real drawings disambiguate by which pipe/duct family the symbol sits in plus its text label, not by the pictogram alone — this is faithful to the source, not a construction error, and should be kept even though it means two differently-*named* hvactikz shapes render identically. |
| 17 | `hvac pump` | 🔄 | `90P01000` "Flüssigkeitspumpe" | Circle + single diagonal chord — the same building block as `hvac fan` (`\hvactikz@rotorpath`, see Decisions). |
| 15 | `hvac expansion vessel` | 🔄 | `90B02021` "Membran-Ausdehnungsgefäß" | Vertical vessel, straight sides, one rounded/domed cap (top only), flat bottom — same silhouette family as `hvac buffer tank` — plus a single horizontal line near the top marking the diaphragm. No mid-height gas-spring triangle (that was the ISO reading, not W6's). |
| 21 | `hvac radiator` | 🔄 | `HKRADIT` "Radiatoren-Heizflächen" | Elongated horizontal bar (elevation view), filled with short evenly-spaced vertical tick hatching along its length — not a coil-in-box with twin dashed pipes. |

### Valve family (`90X0****` / `90K0****`) — Part D continued

**Correction**: `hvac shutoff valve` was wrongly assigned to the bowtie in
the first pass. Per the user's list, shutoff valve is the **Absperrklappe**
family instead:

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `90K01000` | Absperrklappe | Rectangle + single diagonal + a small **filled dot** at the pivot point (butterfly-valve disc) — box-shaped, not a bowtie. |
| `90K01050` | Absperrklappe zur Einregulierung mit einstellbarem Durchfluss (Strangregulierventile) | Same as above + a small balancing/adjustment mark (see `90X01050` below — same mark family). |

The bowtie family (`90X0****`, "mixing valve (je nach Ausführung)" in the
user's list) is a **separate, wider family** covering all valve
configurations on W6 pp. 24–25, not just the three-way mixing valve
originally scoped:

| CAD-Name | Bezeichnung | Construction |
|---|---|---|
| `90X01000` | Ventil bzw. Armaturen; allgemein | Bowtie (apex-to-apex triangles). This is the shape the first pass had wrongly filed under `hvac shutoff valve` — it needs its own name now (e.g. `hvac valve`), since shutoff valve is `90K01000` instead. |
| `90X01030` | Ventil/Armaturen mit Sicherung (Kappenventile) | Bowtie + a small "T"-shaped mark on top (locking cap). |
| `90X01050` | Ventil/Armaturen zur Einregulierung mit einstellbarem Durchfluss (Strangregulierventile) | Bowtie + a small double-line/"≈" mark inside one triangle (adjustable/balancing indicator — the same mark reused on `90K01050` above). |
| `90X02000` | Ventil/Armaturen in Eckform; allgemein | A 90°-bent pipe/duct corner with a single triangle sitting at the bend (corner/angle valve). |
| `90X03000` | Dreiwegeventil/Dreiwegearmatur | Bowtie + a third triangle, apex pointing into the same centre junction from a third direction — this is the shape originally proposed for `hvac mixing valve`. |
| `90X04000` | Vierwegeventil/Vierwegearmatur | Bowtie extended to both axes: four triangles arranged around a centre point (pinwheel). |
| `90X01010` | Membran-Armatur | Bowtie with one triangle drawn filled/hatched solid rather than open outline (diaphragm valve). |

The user's phrase "mixing valve (je nach Ausführung) von 90X02000 bis
90X01010" most likely refers to this whole Armatur family (general / corner
/ three-way / four-way / membrane / capped / balancing) rather than a single
shape — needs confirmation, see Part E.

## Part E — new SAMSON control-technology shapes (additions)

No equivalents exist in the package today; from SAMSON Bild 11 (p. 17) and
Bild 13 (p. 19).

| # | Shape | Source | Construction (own words) |
|---|---|---|---|
| 22 | `hvac actuator hand` | SAMSON Bild 11, "Hand-Stellantrieb" | Short vertical stem topped by a narrow open "Y"/fork (two short diverging strokes). Standalone node, meant to sit above a valve node connected by a plain line. |
| 23 | `hvac actuator membrane` | SAMSON Bild 11, "Membran-Stellantrieb" | Stem topped by a shallow dome/half-ellipse ("mushroom cap") — the pneumatic diaphragm actuator, the most common actuator glyph in the catalogue. |
| 24 | `hvac actuator motor` | SAMSON Bild 11, "Motor-Stellantrieb" | Stem topped by a circle containing the letter "M". |
| 25 | `hvac controller` | SAMSON Bild 11, "Regler" | Rectangle containing a single diagonal line from bottom-left to a point partway up the right edge — distinct from a valve's bowtie. "PI-Regler" is the same box + "PI" text, not a shape-level distinction. |
| 26 | `hvac measuring point` | SAMSON Bild 13 / W6 2.x | Small circle on the end of a stem line, optional horizontal underline at the connection point (medium vs. surface measuring point). Reserved space inside the circle for Kennbuchstaben (top) / EMSR-Stellen-Nummer (bottom), supplied via node label. General-purpose primitive that `hvac heat meter` should be built from. |
| 27 | `hvac motorized damper` | SAMSON Bild 11, "Klappe mit Motorantrieb" | `hvac damper`'s single-diagonal box + a stem rising from the diagonal's pivot to a circled "M" above (same glyph as #24, pre-composed onto a damper). |

## Part F — architecture decision (2026-07-27)

**Decided (via user confirmation):** all variant families are fully
parameterized — one `\pgfdeclareshape` per family, distinguishing marks
selected by pgfkeys-driven style keys read at draw time, not separate
shape names per CAD variant. Applies uniformly to fan, WRG/heat exchanger,
cooler, heater, humidifier, the damper/blade family, the Volumenstromregler
family, and the valve family (**full 7-configuration Armatur family**
confirmed in scope for what was originally just "mixing valve" —
`90X01000`/`90X01030`/`90X01050`/`90X02000`/`90X03000`/`90X04000`/
`90X01010`).

This requires a package-wide parameterization convention (new, see
`hvactikz.sty` changes): a pgfkeys key tree per family under `/tikz/hvac
<family>/.cd`, each key `.store in` a package-private macro
(`\hvactikz@<family>@<key>`), with defaults applied inside the family's
own `/.style` so a node that doesn't override a key never inherits a
leftover value from a previously-drawn node. `\backgroundpath` reads the
macros (not the pgfkeys path directly) at draw time, using `\ifx` chains
or `.is choice` sub-keys that set boolean flag macros instead of TeX
string comparison.

`hvac shutoff valve` keeps its name for the Absperrklappe (butterfly)
family (`90K01000`/`90K01050`, per the correction in Part D); the bowtie
family gets the new name `hvac valve` with a `config=` key for its seven
variants (the three-way "Dreiwege" config is what was originally scoped
as `hvac mixing valve` — that name is retired in favour of `hvac valve,
config=threeway`, pending confirmation this rename is acceptable when
implementation reaches that shape).

## Decisions carried over from the first pass

1. **Full replacement**, not a dual ISO/W6 variant set — `symbol-backlog.md`
   (ISO 14617-2) kept for historical traceability only.
2. **Shared building blocks**: `\hvactikz@rotorpath` (circle + diagonal
   chord) for `hvac fan` + `hvac pump`; a `measuring point` primitive that
   `hvac heat meter` is one labelled instance of.
3. **Compositional actuators, not fused shapes**: `hvac actuator hand/
   membrane/motor` are standalone nodes stacked above a valve/damper node
   with a connecting line, matching SAMSON's own drawing convention.
   `hvac motorized damper` is the one pre-composed exception (explicitly
   catalogued as its own pictogram).
4. ~~Sub-variants deliberately out of scope~~ — **superseded**: the user's
   CAD-name list makes most families' sub-variants explicitly in scope.
   See Part F.
5. **No change found for**: `hvac flexible`, `hvac heat pump`, `hvac boiler`
   — kept as-is, no better source in either document.

## Sources

- `/Users/phil/Daten/Literatur/Normen_Richtlinien/Sonstige/W6_Graphische_Darstellung_von_Anlagen_der_technischen_Gebaeudeausruestung.pdf`
  — read pp. 1–30 of 46 (chapter 1 "Raumlufttechnische Anlagen" in full,
  chapter 2 "EMSR-Technik" in full, chapter 3 "Heizungstechnische Anlagen"
  in full; chapters 4–5, Sanitär/Elektrotechnik, out of scope, not read).
- `/Users/phil/Daten/Literatur/Normen_Richtlinien/Sonstige/samsongroup-symbole-regelungstechnik.pdf`
  — read pp. 1–21 of 28 in full (all pictogram content; pp. 22–28 are prose
  on control strategies with no further symbols).
