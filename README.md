# Resume

个人简历，使用 LaTeX + XeLaTeX 撰写。

## 目录

```
.
├── src/              # LaTeX 源码
│   └── resume.tex    # 简历主文件
├── pdf/              # 编译产物（PDF）
├── .ide/Dockerfile   # 编译环境
├── Makefile          # 编译脚本
├── .gitignore
└── README.md
```

## 编译

```bash
# 编译简历
make

# 清理中间文件
make clean
```

## Docker 编译

```bash
docker build -t resume-builder -f .ide/Dockerfile .
docker run --rm -v $(pwd):/workspace resume-builder
```

## 字体

默认使用 Fandol 字体集（随 TeX Live 自带）。如需使用系统字体（思源等），修改 `src/resume.tex` 中的 `\setCJKmainfont`。
