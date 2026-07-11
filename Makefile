SRC_DIR  = src
PDF_DIR  = pdf

.PHONY: all build preview view clean

all: build

build:
	@mkdir -p $(PDF_DIR)
	node html2pdf.js

preview: killport
	@echo "HTML 预览: http://localhost:8080/resume.html"
	python3 -m http.server 8080 -d $(SRC_DIR)

view: build killport
	@echo "PDF 下载: http://localhost:8080/resume.pdf"
	python3 -m http.server 8080 -d $(PDF_DIR)

killport:
	@lsof -ti:8080 | xargs -r kill -9 2>/dev/null; true

clean:
	@rm -rf $(PDF_DIR)
