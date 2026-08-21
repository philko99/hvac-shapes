# Changelog

All notable changes to `hvactikz` (formerly `hvac-shapes`) are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Added (2026-08-11 to 2026-08-21: `hvac measuring point` maturation)
- New `location`/`messort` keys (DIN 19227 Teil 1): `location` renamed
  `atmedium`/`atsurface` -> `medium`/`surface` (shorter); `messort` =
  `vor ort` (default) / `schaltschrank` / `warte` added (the
  `schaltschrank`/`warte` underline marks are scaffolded but not drawn
  yet -- left for hand-drawing, see the shape's own comments).
- `location=surface`: small white-filled, black-bordered circle at the
  stem's connection point (opaque, so it correctly hides a duct/pipe
  line it sits on top of).
- Circle -> "Langloch" (stadium/capsule) auto-stretch: the shape now
  degenerates to a true circle for short Kennbuchstaben and smoothly
  stretches into a capsule for longer ones, instead of a fixed-radius
  circle that either clipped long labels or never fully closed for
  short ones.
- `\hvactikzfont` (`hvactikz.sty`): a sub-`\tiny` font size for
  in-diagram text, using a locally-scoped switch to Latin Modern (plain
  Computer Modern only ships in fixed discrete sizes and silently
  rounds anything below 5pt back up to 5pt).
- `README.md`: quick-start example, installation (no CTAN release yet),
  module/category overview, the `\hvactikzunit` and pgfkeys-variant-key
  concepts, build targets, pointers to `CONTRIBUTING.md` and
  `doc/symbol-backlog-w6-samson.md`.

### Fixed (2026-08-18 to 2026-08-21: `hvac measuring point` text placement & sizing)
- The shape never defined its own `text` anchor, so node content
  silently fell back to centring on the *whole* bounding box (circle +
  stem), not just the circle -- added a proper `\anchor{text}` override.
- That anchor's radius was a fixed `\hvactikzunit`-relative constant,
  decoupled from whatever `minimum height` a caller (e.g. `hvac heat
  meter`'s larger override) actually used, producing a capsule that
  never degenerated to a true circle even with empty text. Radius is
  now derived from each node's own current height instead.
- Multi-line `align=center` content (`{Kennbuchstaben\\EMSR-Nummer}`)
  rendered offset from the intended centre, both vertically and
  horizontally: tikz builds aligned multi-line content as a plain
  `\vbox{\halign{...}}`, and a TeX box's native placement reference is
  its left edge/baseline, not its visual centre. Compensated in
  `\anchor{text}` using the finished text box's own `\wd`/`\ht`/`\dp`.
- `inner sep` split into separate `inner xsep`/`inner ysep`: a single
  shared value either let short labels (e.g. "TIC") over-stretch the
  Langloch unnecessarily, or let longer ones (e.g. "PDISAHL") touch the
  capsule's rounded ends with no margin -- tuned independently per axis.

### Added (2026-07-29 to 2026-08-01: connection-point anchors)
- `hvac valve`: `inlet`/`outlet1`/`outlet2`/`outlet3` named anchors
  across all `config` variants (bowtie/corner/threeway/fourway).
- `hvac buffer tank`: `bottom`/`left`/`upper right`/`lower right` named
  anchors (positional rather than flow-direction names, since the
  `internal heat exchanger=false` case reuses the same two physical
  connections for both directions).

### Fixed (2026-07-28 to 2026-08-18: various rendering bugs found post-redesign)
- `hvac humidifier`: removed an unspecified divider line present on all
  variants, corrected the "f" mnemonic mark, fixed the `steamexternal`
  circle floating outside its box.
- `hvac measuring point` (pre-dating the `location`/`messort` rework
  above): the `atsurface`/`atmedium` underline sat almost exactly on
  the circle's own boundary, making the two visually indistinguishable.
- `hvac fire damper`: was a pre-W6 leftover never migrated onto the
  redesign (still drew old ad-hoc fire-resistance hatch ticks); now
  matches `hvac damper`'s `smoke` blade per the backlog spec.
- `\pgfpathcircle`'s scratch-register clobbering is wider than
  previously documented and order-dependent when the radius argument
  itself references `\pgf@xc`/`\pgf@yc` inline -- fixed 3 affected
  instances (`hvac humidifier` circles, `hvac damper` VAV marks).
- `\pgfsetdash` clobbers `\pgf@xa`/`\pgf@xb` too, not just
  `\pgf@ya`/`\pgf@yb` as the name might suggest.
- `hvac damper`, `blade=overflow`: an arrow-tip-decorated
  `\pgfusepath{draw}` clobbers `\pgf@xa`/`\pgf@ya`/etc. same as other
  primitives -- the blade's pivot-dot position was computed *after*
  such a call, producing a wildly mispositioned, oversized stray dot
  elsewhere on the page. Also removed a dead `\pgfpathmoveto` reading
  stale, never-reset registers left over from an earlier node.
- `hvac damper`, `blade=switch`: a stray `\pgfya` typo (undefined
  control sequence) and, once fixed, the revealed underlying angle bug
  -- both diagonals sloped the same direction instead of true
  +45°/-45°, since the box isn't square and equal `\pgf@xc`/`\pgf@yc`
  *fractions* don't give equal absolute lengths.
- 7 ventilation shape families (filter, moisture remover, silencer,
  fan/pump rotor, heater, cooler, WRG heat exchanger) corrected against
  user-supplied reference images: chevron/rotor-gap geometry, portrait
  aspect ratio, steam-tick centring, heater-electric lightning bolt
  alignment, and an algebraically-derived parallel-arm constraint for
  the humidified double-chevron mark.

### Changed (2026-07-27: W6/SAMSON redesign, supersedes the ISO 14617-2 pass below)
- Switched the package's visual language from ISO 14617-2 to **W6**
  ("Werksnorm 6: Graphische Darstellung von Anlagen der technischen
  Gebäudeausrüstung", Flughafen Leipzig/Halle, angelehnt an DIN EN 13779 /
  DIN EN ISO 10268) and **SAMSON AG "Begriffe und Symbole der
  Regelungstechnik"** (DIN 19226/19227/19221) -- closer to real plant
  schematics in practice than ISO 14617-2. Full construction mapping in
  `doc/symbol-backlog-w6-samson.md`; the superseded ISO mapping is kept at
  `doc/symbol-backlog.md` for historical reference only.
- **Redrew all 21 existing shapes** against W6/SAMSON: `hvac filter`,
  `hvac moisture remover`, `hvac silencer` (simpler box+diagonal/arrow/
  baffle marks, replacing the ISO-era zigzag/mesh/dashed-baffle readings);
  `hvac heat exchanger`, `hvac heater`, `hvac cooler` (replaced the shared
  ISO coil zig-zag with W6's box+diagonal/X-cross/inset-box family, see
  new `medium`/`variant` keys below); `hvac fan`, `hvac pump` (replaced the
  propeller/dashed-shaft-axis readings with a shared circle+diagonal
  "rotor" mark, `\hvactikz@rotorpath`, matching W6's single shared
  rotating-machine pictogram for fans, compressors, and pumps alike);
  `hvac humidifier`, `hvac damper`, `hvac vav` (see new parameterization
  below); `hvac expansion vessel` (simplified to the same vessel silhouette
  as `hvac buffer tank` + a diaphragm line, dropped the ISO gas-spring
  triangle); `hvac radiator` (replaced the coil-in-box + twin dashed pipes
  with a plain hatched horizontal bar, W6's "Radiatoren-Heizflächen"
  elevation view).
- **`hvac shutoff valve` semantic correction**: now W6 3.2 "Absperrklappe"
  (90K01000, box + diagonal + filled pivot dot, a butterfly-damper
  pictogram) -- it was wrongly mapped to the bowtie in an earlier pass of
  this same redesign. The bowtie ("Ventil bzw. Armaturen", W6 90X0****) is
  now the new `hvac valve` shape instead (`config` key: `general` default,
  `capped`, `balancing`, `corner`, `threeway`, `fourway`, `membrane`).
  `hvac mixing valve` is kept as a backward-compatible style alias for
  `hvac valve, config=threeway`.
- **Full parameterization architecture**: many W6 CAD-catalogued variant
  families are now exposed via `/tikz` style keys on a single shape,
  rather than one shape name per variant (see `hvactikz.sty` for the
  shared pgfkeys convention: keys registered once, defaults re-applied in
  each family's own `/.style` to avoid leaking a previous node's value,
  `\backgroundpath` branches via `\ifx` against pre-defined constant
  macros). New keys: `medium` (`hvac heater`/`hvac cooler`: water default/
  steam/electric, `hvac heater` also `humidified`), `variant` (`hvac heat
  exchanger`: general default/steam/crossflow/rotary/plate), `humidifier
  type` (`hvac humidifier`: steam default + 6 more W6 sub-types), `blade`
  (`hvac damper`: simple default/airtight/louvresame/louvreopposed/check/
  overflow/smoke), `vordruckausgleich` + `hilfsenergie` (`hvac vav`: the
  ~12-combination Volumenstromregler family), `config` (`hvac valve`/
  `hvac shutoff valve`), `housing` (`hvac fan`: true default for the
  duct-chain-consistent boxed reading, false for W6's bare 0V03000),
  `internal heat exchanger` (`hvac buffer tank`), `location` (`hvac
  measuring point`: atmedium default/atsurface).
- `hvac heat meter` is now a style alias for the new `hvac measuring
  point` primitive (both W6 and SAMSON independently show heat metering as
  a DIN 19227 measuring circle, not a nested-rectangle instrument icon).

### Added (2026-07-27, SAMSON control-technology shapes)
- New module `hvactikz-control.code.tex`: `hvac actuator hand/membrane/
  motor` (standalone stem+head nodes meant to be stacked above a valve/
  damper node and joined by a plain line, matching SAMSON's own drawing
  convention), `hvac controller` (Regler box+diagonal), `hvac measuring
  point` (DIN 19227 EMSR measuring circle on a stem, general-purpose
  primitive), `hvac motorized damper` (the one pre-composed valve+actuator
  exception, since SAMSON catalogues "Klappe mit Motorantrieb" as its own
  named pictogram).
- W6 Luftart (Tabelle 1.3, RLT) and Leitungsart (Tabelle 3.3, Heizung)
  colour/dash-coded duct and pipe path styles in `hvactikz-ducts.code.tex`:
  `hvac duct au/vau/fo/nfo/ab/nab/um/mi/zu`, `hvac stage 1-4` (thermodynamic
  treatment-stage colour overlay), `hvac pipe hvl/hrl/fwvl/fwrl`.
- `doc/symbol-backlog-w6-samson.md`: full W6/SAMSON construction mapping
  for all 21 redrawn shapes + 6 new control shapes, with re-verified notes
  on a handful of ambiguous readings (confirmed against the source PDF a
  second time where the first pass flagged uncertainty).

### Changed (pre-existing, ISO 14617-2 pass)
- Renamed package from `hvac-shapes` to `hvactikz`
- Split `hvactikz.sty` into a core loader plus category modules
  (`hvactikz-ventilation.code.tex`, `hvactikz-ducts.code.tex`,
  `hvactikz-heating.code.tex`); introduced a package-wide base unit
  (`\hvactikzunit` / `/hvactikz/unit` key, default `1cm`) so symbol sizes
  scale consistently, circuitikz-style
- Redrew `hvac flexible` and `hvac moisture remover` to match their ISO
  14617-2 construction (see `doc/symbol-backlog.md`); `hvac flexible` also
  had a real rendering bug (drew far outside its node bounds) caused by
  `\pgfpathcurveto` silently overwriting PGF's `\pgf@xa`/`\pgf@ya` scratch
  registers -- fixed via package-private scratch registers
  (`\hvactikz@xa` etc. in `hvactikz.sty`)
- Unified `hvac heat exchanger`, `hvac heater`, `hvac cooler` (new), and
  `hvac radiator` (new) on a single shared "coil" building block
  (`\hvactikz@coilpath`), matching ISO 14617-2's own "Heating or cooling
  coil" (Entry 9.1.1.1, GSD 2501) -- the standard does not distinguish
  these devices graphically, only by external labelling. `hvac heater`
  (theta-up arrow) and `hvac cooler` (theta-down arrow) get a directional
  mark by analogy to ISO's own theta-arrow convention used normatively for
  `hvac heat pump` (R895 / Entry 17.4.1.1) -- confirmed via Annex A / Table
  A.1 that no such mark is normatively sanctioned for entry 9.1.1.1 itself.
  `hvac heat exchanger` previously used an unrelated X-cross design
  invented before the ISO alignment work.
- Removed `hvac muffler`: no separate ISO 14617-2 entry exists for it
  (only "Silencer" is listed); `hvac silencer` is now the only shape for
  this component.

### Added
- Ventilation shapes: `hvac humidifier`, `hvac damper`, `hvac cooler`
  (all matched to a clean ISO 14617-2 entry, or by analogy for the
  theta-arrow -- see above)
- Heating shapes: `hvac heat pump`, `hvac boiler`, `hvac shutoff valve`,
  `hvac expansion vessel`, `hvac radiator`, `hvac pump` (all matched to a
  clean ISO 14617-2 entry)
- Ventilation shapes with no ISO 14617-2 entry, matched instead to DIN EN
  12792 ("Ventilation for buildings -- Symbols, terminology and graphical
  symbols", still current -- normatively referenced by DIN EN 16798-3):
  `hvac vav`, `hvac fire damper`
- Heating shapes with no ISO 14617-2 entry, drawn as the closest
  corroborated generic/analogous symbol after checking DIN EN 12792,
  DIN 19227, and other reference material (see
  `doc/symbol-backlog.md`): `hvac mixing valve`, `hvac heat meter`,
  `hvac buffer tank`
- `doc/symbol-backlog.md`: ISO 14617-2 mapping for all 23 M11-relevant
  symbol names, with status (direct match / shared generic building block /
  no ISO equivalent) and construction notes; extended with DIN EN 12792 /
  DIN 19227 / other-standards research for the 5 symbols with no ISO
  14617-2 entry
- Package documentation (`doc/hvactikz-doc.tex`)
- Example diagrams (`example/hvac-lueftung.tex`, `example/hvac-heizung.tex`)
- LPPL 1.3c license
- Makefile for building documentation and examples

### Fixed
- `\pgfpathrectanglecorners` clobbers PGF's `\pgf@xa`/`\pgf@ya` scratch
  registers when called more than once with corner arguments derived from
  those same registers (found while implementing `hvac heat meter`, whose
  two overlapping rectangles were drawn far outside the node until fixed
  via the package-private `\hvactikz@xa` etc. registers) -- see
  `hvactikz.sty`

## [0.1.0] - 2025-11-19

### Added
- Initial ventilation shapes: `hvac filter`, `hvac moisture remover`,
  `hvac silencer`, `hvac muffler`, `hvac heat exchanger`, `hvac heater`,
  `hvac fan`, `hvac flexible`
- Duct styles: `hvac duct`, `hvac duct arrow`, `hvac duct double`
- Custom anchors `inlet`/`outlet` on `hvac filter`
- Custom anchors `inlet_west`, `outlet_west`, `inlet_east`, `outlet_east`
  on `hvac heat exchanger`
