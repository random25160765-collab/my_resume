FROM node:22-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    chromium \
    libgbm1 \
    libasound2 \
    fonts-noto-cjk \
    && rm -rf /var/lib/apt/lists/*

ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium

WORKDIR /workspace
COPY package.json ./
RUN npm install

ENTRYPOINT ["node", "html2pdf.js"]
