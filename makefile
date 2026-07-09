FILENAME = main
PRESENTATION_DIR = presentazione
PRESENTATION_FILE = presentazione

.PHONY: all slides clean clean-slides clean-all

all:
	mkdir -p out
	latexmk -pdf -outdir=out $(FILENAME).tex
	cp out/$(FILENAME).pdf .

slides:
	mkdir -p $(PRESENTATION_DIR)/out
	cd $(PRESENTATION_DIR) && latexmk -pdf -outdir=out $(PRESENTATION_FILE).tex
	cp $(PRESENTATION_DIR)/out/$(PRESENTATION_FILE).pdf $(PRESENTATION_DIR)/

clean:
	rm -rf out

clean-slides:
	rm -rf $(PRESENTATION_DIR)/out

clean-all: clean clean-slides