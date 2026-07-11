const puppeteer = require('puppeteer');
const path = require('path');

(async () => {
    const browser = await puppeteer.launch({
        headless: true,
        args: ['--no-sandbox', '--disable-setuid-sandbox']
    });
    const page = await browser.newPage();
    const htmlPath = path.resolve(__dirname, 'src/resume.html');
    await page.goto(`file://${htmlPath}`, { waitUntil: 'networkidle0' });
    await page.pdf({
        path: path.resolve(__dirname, 'pdf/resume.pdf'),
        format: 'A4',
        margin: { top: '0', bottom: '0', left: '0', right: '0' },
        printBackground: true,
        displayHeaderFooter: false,
    });
    await browser.close();
    console.log('PDF 生成完成: pdf/resume.pdf');
})();
