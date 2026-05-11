.PHONY: all doc examples clean distclean

all: doc examples

doc:
	cd doc && pdflatex -interaction=nonstopmode hvac-shapes-doc.tex \
	         && pdflatex -interaction=nonstopmode hvac-shapes-doc.tex

examples:
	cd example && pdflatex -interaction=nonstopmode hvac-lueftung.tex
	cd example && pdflatex -interaction=nonstopmode hvac-heizung.tex

clean:
	find . \( -name "*.aux" -o -name "*.log" -o -name "*.toc" \
	          -o -name "*.out" -o -name "*.fls" -o -name "*.fdb_latexmk" \
	          -o -name "*.synctex.gz" \) -delete

distclean: clean
	rm -f doc/hvac-shapes-doc.pdf example/hvac-lueftung.pdf example/hvac-heizung.pdf
