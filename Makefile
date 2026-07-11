SRC_DIR  = src
PDF_DIR  = pdf
TEX      = $(wildcard $(SRC_DIR)/*.tex)
PDFS     = $(patsubst $(SRC_DIR)/%.tex,$(PDF_DIR)/%.pdf,$(TEX))
ENGINE   = xelatex
LATEXMK  = latexmk -$(ENGINE) -interaction=nonstopmode

.PHONY: all build clean pull

all: build

pull:
	git pull origin main

build: $(PDFS)

$(PDF_DIR)/%.pdf: $(SRC_DIR)/%.tex
	@mkdir -p $(PDF_DIR)
	cd $(SRC_DIR) && $(LATEXMK) -output-directory=../$(PDF_DIR) $(notdir $<)

clean:
	cd $(SRC_DIR) && $(LATEXMK) -C
	@rm -f $(PDF_DIR)/*.pdf $(PDF_DIR)/*.aux $(PDF_DIR)/*.log $(PDF_DIR)/*.out $(PDF_DIR)/*.fls $(PDF_DIR)/*.fdb_latexmk $(PDF_DIR)/*.synctex.gz $(PDF_DIR)/*.xdv
