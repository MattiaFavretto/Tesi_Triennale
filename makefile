FILENAME = main

.PHONY: all clean

all:
	mkdir -p out
	latexmk -pdf -outdir=out $(FILENAME).tex
	cp out/$(FILENAME).pdf .

clean:
	rm -rf outm