SRC_DIR  = src
PDF_DIR  = pdf
TEX      = $(wildcard $(SRC_DIR)/*.tex)
HTML     = $(wildcard $(SRC_DIR)/*.html)
TEX_PDF  = $(patsubst $(SRC_DIR)/%.tex,$(PDF_DIR)/%.pdf,$(TEX))
HTML_PDF = $(patsubst $(SRC_DIR)/%.html,$(PDF_DIR)/%.pdf,$(HTML))
ENGINE   = xelatex
LATEXMK  = latexmk -$(ENGINE) -interaction=nonstopmode

.PHONY: all build clean pull

all: build

pull:
	git pull origin main

build: $(TEX_PDF) $(HTML_PDF)

# LaTeX 编译
$(PDF_DIR)/%.pdf: $(SRC_DIR)/%.tex
	@mkdir -p $(PDF_DIR)
	cd $(SRC_DIR) && $(LATEXMK) -output-directory=../$(PDF_DIR) $(notdir $<)

# HTML 转 PDF
$(PDF_DIR)/%.pdf: $(SRC_DIR)/%.html
	@mkdir -p $(PDF_DIR)
	node html2pdf.js

clean:
	cd $(SRC_DIR) && $(LATEXMK) -C
	@rm -f $(PDF_DIR)/*.pdf $(PDF_DIR)/*.aux $(PDF_DIR)/*.log $(PDF_DIR)/*.out $(PDF_DIR)/*.fls $(PDF_DIR)/*.fdb_latexmk $(PDF_DIR)/*.synctex.gz $(PDF_DIR)/*.xdv
