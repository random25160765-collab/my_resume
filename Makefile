SRC_DIR  = src
PDF_DIR  = pdf

.PHONY: all build preview clean

all: build

build:
	@mkdir -p $(PDF_DIR)
	node html2pdf.js

preview:
	@echo "预览地址: http://localhost:8080"
	python3 -m http.server 8080 -d $(SRC_DIR)

clean:
	@rm -rf $(PDF_DIR)
