SRC_DIR  = src
PDF_DIR  = pdf

.PHONY: all build clean

all: build

build:
	@mkdir -p $(PDF_DIR)
	node html2pdf.js

clean:
	@rm -rf $(PDF_DIR)
