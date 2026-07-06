# Changelog

All notable changes to `hvactikz` (formerly `hvac-shapes`) are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Changed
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

### Added
- Ventilation shapes: `hvac humidifier`, `hvac damper` (both matched to a
  clean ISO 14617-2 entry)
- Heating shapes: `hvac heat pump`, `hvac boiler`, `hvac shutoff valve`,
  `hvac expansion vessel` (all matched to a clean ISO 14617-2 entry)
- `doc/symbol-backlog.md`: ISO 14617-2 mapping for all 23 M11-relevant
  symbol names, with status (direct match / shared generic building block /
  no ISO equivalent) and construction notes
- Package documentation (`doc/hvactikz-doc.tex`)
- Example diagrams (`example/hvac-lueftung.tex`, `example/hvac-heizung.tex`)
- LPPL 1.3c license
- Makefile for building documentation and examples

### Not yet implemented
- `hvac cooler`, `hvac heat exchanger`, `hvac heater`, `hvac radiator`
  share ISO's generic "heating or cooling coil" building block (not yet
  reconciled with the existing distinct-looking shapes, see open decision
  in `doc/symbol-backlog.md`)
- `hvac fire damper`, `hvac vav`, `hvac heat meter`, `hvac mixing valve`,
  `hvac buffer tank` have no clean single-entry ISO 14617-2 match
  (deprioritised pending direction on compositional/analogous symbols)
- `hvac pump`: ISO match identified (GSD 2301) but not yet drawn

## [0.1.0] - 2025-11-19

### Added
- Initial ventilation shapes: `hvac filter`, `hvac moisture remover`,
  `hvac silencer`, `hvac muffler`, `hvac heat exchanger`, `hvac heater`,
  `hvac fan`, `hvac flexible`
- Duct styles: `hvac duct`, `hvac duct arrow`, `hvac duct double`
- Custom anchors `inlet`/`outlet` on `hvac filter`
- Custom anchors `inlet_west`, `outlet_west`, `inlet_east`, `outlet_east`
  on `hvac heat exchanger`
