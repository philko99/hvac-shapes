# Contributing

## Symbol source principle

Symbols in this package are inspired by graphical symbol standards such as
ISO 14617 ("Graphical symbols for diagrams"), but they are **redrawn from the
symbol's functional description** (proportions, line conventions, meaning),
not traced or copied from the standard's PDF artwork. The ISO document itself
is a purchased, copyrighted work — only the underlying functional idea of a
symbol (which is not copyrightable) is reused, never the graphic asset.

When adding a new symbol:
- Describe the symbol's function and defining visual elements in your own
  words/sketch first.
- Implement it as a new `\pgfdeclareshape` (or TikZ style/pic once the
  modular structure lands), sized relative to the package's base unit.
- Do not screenshot, trace, or embed any image extracted from the ISO PDF.
- If useful for traceability, reference the standard's stable GSD
  registration number in a code comment (e.g. `% GSD 4112`), not the
  edition-dependent Entry No.
