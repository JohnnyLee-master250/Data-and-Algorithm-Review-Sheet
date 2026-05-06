PDF=Data-and-Algorithm-Review-Sheet.pdf

.PHONY: all clean

all: $(PDF)

$(PDF): main.tex
	latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build main.tex
	cp build/main.pdf $(PDF)

clean:
	latexmk -C -outdir=build main.tex
	rm -rf build
