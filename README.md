# hvactikz

TikZ shapes for drawing HVAC (heating, ventilation, air conditioning) and
building-automation system diagrams — plant schematics, EMSR/DIN 19227
control loops, and duct/pipe networks — as native `\pgfdeclareshape` nodes
you can wire together with ordinary TikZ paths.

Status: unreleased, actively developed (`v0.1`, see `CHANGELOG.md`). Not on
CTAN yet; use it directly from a local clone (see Installation below).

## Quick example

```latex
\documentclass[tikz, border=5pt]{standalone}
\usetikzlibrary{positioning}
\usepackage{hvactikz}

\begin{document}
\begin{tikzpicture}[node distance=2cm]
\node[hvac filter]                                  (filter) {};
\node[hvac heat exchanger, right=of filter]         (hx)     {};
\node[hvac heater, medium=steam, right=of hx]       (heater) {};
\node[hvac fan, right=of heater]                    (fan)    {};

\draw[hvac duct arrow] (filter.west) ++(-1.5,0) -- (filter.west);
\draw[hvac duct]       (filter.east) -- (hx.west);
\draw[hvac duct]       (hx.east)     -- (heater.west);
\draw[hvac duct]       (heater.east) -- (fan.west);
\draw[hvac duct arrow] (fan.east)    -- ++(1.5,0);
\end{tikzpicture}
\end{document}
```

More complete examples (a ventilation train and a two-pipe heating circuit)
are in `example/hvac-lueftung.tex` and `example/hvac-heizung.tex`.

## Installation

No CTAN package yet — point TeX at the repo directly:

- **One-off / single project**: copy `hvactikz.sty` and the four
  `hvactikz-*.code.tex` module files next to your `.tex` document (they
  must stay together, `hvactikz.sty` `\input`s the others), or set
  `TEXINPUTS=/path/to/hvactikz:$TEXINPUTS` before running `pdflatex`/
  `lualatex` (this is what `Makefile`'s own `doc`/`examples` targets do).
- **System-wide**: symlink (or copy) the repo into your local texmf tree,
  e.g. `~/Library/texmf/tex/latex/hvactikz` on macOS or
  `~/texmf/tex/latex/hvactikz` on Linux, then `\usepackage{hvactikz}`
  resolves from any document without `TEXINPUTS`.

Requires `tikz`/`pgf` and the `shapes.geometric` and `arrows.meta` TikZ
libraries (loaded automatically by `hvactikz.sty`). Works under both
`pdflatex` and `lualatex`.

## Package overview

Shapes are grouped into four modules, loaded automatically by
`hvactikz.sty`:

| Module | Covers |
|---|---|
| `hvactikz-ventilation.code.tex` | Air handling: filter, moisture remover, silencer, flexible connector, fan, heater, cooler, heat exchanger, humidifier, damper, VAV (Volumenstromregler) |
| `hvactikz-heating.code.tex` | Heating circuits: heat pump, boiler, valves, buffer tank, expansion vessel, radiator, pump |
| `hvactikz-control.code.tex` | DIN 19227 control technology: actuators (hand/membrane/motor), controller, measuring point, motorized damper |
| `hvactikz-ducts.code.tex` | Duct/pipe line styles (colour- and dash-coded per W6/DIN EN 13779 air-type and pipe-type conventions) |

Every shape's construction is documented directly above its
`\pgfdeclareshape` in the corresponding `.code.tex` file, including the
source (W6 CAD-name / SAMSON Bild number) it was redrawn from.

### Base unit

All shape dimensions are multiples of one base length, `\hvactikzunit`
(default `1cm`), so the whole symbol set can be resized consistently in one
place:

```latex
\pgfkeys{/hvactikz/unit=0.8cm}
```

### Parameterized variant families

Several shapes cover multiple catalogued variants through `pgfkeys`-driven
style keys rather than one shape name per variant, e.g.:

```latex
\node[hvac heater, medium=steam] {};
\node[hvac damper, blade=louvresame] {};
\node[hvac valve, config=threeway] {};
\node[hvac vav, vordruckausgleich=konstant, hilfsenergie=electric] {};
\node[hvac measuring point, location=surface, messort=schaltschrank,
      align=center] {TIC\\1234};
```

The full key/value matrix for every parameterized shape is rendered in the
symbol reference (see below).

## Symbol reference

`doc/hvactikz-reference.tex` renders every shape and every documented
variant, one section per category, each cell labelled with its
`key=value` and source CAD-name. Build it locally:

```sh
cd doc && pdflatex hvactikz-reference.tex
```

(PDFs aren't committed to the repo — see `.gitignore` — regenerate them
after cloning.) `doc/hvactikz-doc.tex` is the older, narrower package
documentation; `doc/symbol-backlog-w6-samson.md` has the full prose
construction mapping (source → shape) that both were built from.

## Building

```sh
make all       # doc/hvactikz-doc.pdf + both example PDFs
make doc       # just the doc PDF
make examples  # just the two example PDFs
make clean     # remove LaTeX aux files
make distclean # also remove generated PDFs
```

## Design principles

Symbols are **redrawn from their functional description**, not traced or
copied from any source standard's artwork — see `CONTRIBUTING.md` for the
full principle and what that means for contributions. The visual language
follows two real-world references rather than ISO 14617-2 (see
`doc/symbol-backlog-w6-samson.md` for why): **W6** ("Werksnorm 6:
Graphische Darstellung von Anlagen der technischen Gebäudeausrüstung",
Flughafen Leipzig/Halle, angelehnt an DIN EN 13779 / DIN EN ISO 10268) and
**SAMSON AG "Begriffe und Symbole der Regelungstechnik"** (DIN
19226/19227/19221) for the control-technology module.

## License

LPPL 1.3c (or later) — see `LICENSE`. Copyright 2025 Philipp Kopp.
