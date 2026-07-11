# Resume

个人简历，使用 HTML + Puppeteer 生成 PDF。

## 目录

```
.
├── src/                  # 源码
│   └── resume.html       # 简历 HTML
├── pdf/                  # 生成的 PDF
├── html2pdf.js           # HTML → PDF 转换脚本
├── .ide/Dockerfile       # Docker 构建环境
├── Makefile              # 构建脚本
├── package.json
└── README.md
```

## 本地构建

```bash
# 安装依赖
npm install

# 生成 PDF
make
# 或
node html2pdf.js
```

## Docker 构建

```bash
docker build -t resume-builder -f .ide/Dockerfile .
docker run --rm -v $(pwd):/workspace resume-builder
```

## 自定义

编辑 `src/resume.html`，修改内容后重新运行 `make` 即可。
