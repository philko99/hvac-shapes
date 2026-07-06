.PHONY: all doc examples clean distclean

all: doc examples

doc:
	cd doc && TEXINPUTS=..:$$TEXINPUTS pdflatex -interaction=nonstopmode hvactikz-doc.tex \
	         && TEXINPUTS=..:$$TEXINPUTS pdflatex -interaction=nonstopmode hvactikz-doc.tex

examples:
	cd example && TEXINPUTS=..:$$TEXINPUTS pdflatex -interaction=nonstopmode hvac-lueftung.tex
	cd example && TEXINPUTS=..:$$TEXINPUTS pdflatex -interaction=nonstopmode hvac-heizung.tex

clean:
	find . \( -name "*.aux" -o -name "*.log" -o -name "*.toc" \
	          -o -name "*.out" -o -name "*.fls" -o -name "*.fdb_latexmk" \
	          -o -name "*.synctex.gz" \) -delete

distclean: clean
	rm -f doc/hvactikz-doc.pdf example/hvac-lueftung.pdf example/hvac-heizung.pdf
