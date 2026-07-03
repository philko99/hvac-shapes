# Changelog

All notable changes to `hvactikz` (formerly `hvac-shapes`) are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Changed
- Renamed package from `hvac-shapes` to `hvactikz`

### Added
- Ventilation shapes: `hvac cooler`, `hvac humidifier`, `hvac damper`,
  `hvac fire damper`, `hvac vav`
- Heating shapes: `hvac heat pump`, `hvac boiler`, `hvac buffer tank`,
  `hvac pump`, `hvac mixing valve`, `hvac shutoff valve`, `hvac radiator`,
  `hvac heat meter`, `hvac expansion vessel`
- Package documentation (`doc/hvactikz-doc.tex`)
- Example diagrams (`example/hvac-lueftung.tex`, `example/hvac-heizung.tex`)
- LPPL 1.3c license
- Makefile for building documentation and examples

## [0.1.0] - 2025-11-19

### Added
- Initial ventilation shapes: `hvac filter`, `hvac moisture remover`,
  `hvac silencer`, `hvac muffler`, `hvac heat exchanger`, `hvac heater`,
  `hvac fan`, `hvac flexible`
- Duct styles: `hvac duct`, `hvac duct arrow`, `hvac duct double`
- Custom anchors `inlet`/`outlet` on `hvac filter`
- Custom anchors `inlet_west`, `outlet_west`, `inlet_east`, `outlet_east`
  on `hvac heat exchanger`
