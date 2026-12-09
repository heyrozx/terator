// Generates the Google Play listing images in ../ from the raw app
// screenshots in ./screens (390 × 844 pt captured at 3×, light app theme).
// Needs Node.js with Playwright (Chromium). Fonts come from assets/fonts,
// so no internet is needed:
//   node store/source/generate.js
const fs = require('fs');
const path = require('path');
const { chromium } = require('playwright');

const SRC = __dirname;
const OUT = path.join(SRC, '..');
const ROOT = path.join(SRC, '..', '..');

const dataUri = (file, type = 'image/png') =>
  `data:${type};base64,${fs.readFileSync(file).toString('base64')}`;
const screen = (name) => dataUri(path.join(SRC, 'screens', `${name}.png`));
const font = (w) => dataUri(path.join(ROOT, 'assets', 'fonts', `Roboto-${w}.ttf`), 'font/ttf');
const LOGO = dataUri(path.join(ROOT, 'assets', 'img', 'ic_launcher.png'));
const icon = (name) =>
  fs.readFileSync(path.join(SRC, 'icons', `${name}.svg`), 'utf8')
    .replace(/<!--[\s\S]*?-->/g, '')
    .replace(/width="24"/, 'width="100%"').replace(/height="24"/, 'height="100%"');

// App colours (lib/core/styles.dart).
const BRAND = '#3B3FE6';
const BRAND_DARK = '#2A2DB8';
const BRAND_SOFT = '#EBEBFC';
const INK = '#242424';
const CANVAS = '#F5F5F5';

// Screens are 390 pt wide; the mockup adds a 30 pt status bar above them.
const SCREEN_W = 390;
const SCREEN_H = 844 + 30;

const BASE_CSS = `
  @font-face { font-family: Roboto; font-weight: 400; src: url(${font(400)}); }
  @font-face { font-family: Roboto; font-weight: 500; src: url(${font(500)}); }
  @font-face { font-family: Roboto; font-weight: 700; src: url(${font(700)}); }
  * { margin: 0; padding: 0; box-sizing: border-box; }
  body { font-family: Roboto, sans-serif; overflow: hidden; position: relative;
         -webkit-font-smoothing: antialiased; }
  .brand { background: ${BRAND}; color: #fff; }
  .light { background: ${BRAND_SOFT}; color: ${INK}; }
  .copy { position: absolute; z-index: 10; }
  .copy h1 { font-weight: 700; letter-spacing: -0.02em; line-height: 1.08; }
  .copy p { font-weight: 400; line-height: 1.35; margin-top: 22px; }
  .brand .copy p { color: rgba(255,255,255,.82); }
  .light .copy p { color: #4A4A5A; }
  .tag { display: inline-flex; align-items: center; gap: 10px; padding: 10px 20px 10px 14px;
         border-radius: 999px; font-weight: 700; font-size: 28px; margin-bottom: 26px; }
  .tag svg { width: 30px; height: 30px; }
  .tag.premium { background: #FBF1D3; color: #6E4B00; }

  /* Phone: graphite metal frame, black bezel, punch-hole camera, glass glare,
     power + volume keys on the right edge. All sizes scale with --w. */
  .phone { position: absolute; width: var(--w); transform-origin: 50% 50%;
           border-radius: calc(var(--w) * .135);
           padding: calc(var(--w) * .012);
           background: linear-gradient(135deg, #5B5F66 0%, #2B2E33 22%, #4A4E55 48%, #1E2024 75%, #3C4046 100%);
           box-shadow: 0 calc(var(--w) * .09) calc(var(--w) * .16) rgba(20, 22, 60, .30),
                       0 calc(var(--w) * .02) calc(var(--w) * .04) rgba(20, 22, 60, .22); }
  .phone .bezel { position: relative; border-radius: calc(var(--w) * .123);
                  padding: calc(var(--w) * .024); background: #050505;
                  box-shadow: inset 0 0 0 calc(var(--w) * .002) #2E3135; }
  .phone .screen { position: relative; overflow: hidden; border-radius: calc(var(--w) * .10);
                   aspect-ratio: ${SCREEN_W} / ${SCREEN_H}; background: ${CANVAS}; }
  .phone .view { position: relative; overflow: hidden; aspect-ratio: ${SCREEN_W} / 844; }
  .phone .zoom { position: absolute; left: 0; top: 0; width: 100%; transform-origin: 0 0; }
  .phone .status { height: calc(var(--sw) * ${30 / SCREEN_W}); display: flex; align-items: center;
                   justify-content: space-between; padding: 0 7%; color: ${INK};
                   font-weight: 500; font-size: calc(var(--sw) * .036); background: ${CANVAS}; }
  .phone .status .sys { display: flex; gap: calc(var(--sw) * .014); align-items: center; }
  .phone .status svg { height: calc(var(--sw) * .032); width: auto; }
  .phone .shot { display: block; width: 100%; }
  .phone .cam { position: absolute; z-index: 3; left: 50%; top: calc(var(--sw) * ${15 / SCREEN_W});
                width: calc(var(--sw) * .034); aspect-ratio: 1; transform: translate(-50%, -50%);
                border-radius: 50%;
                background: radial-gradient(circle at 35% 35%, #3A4A6A 0 14%, #0B0F1A 30%, #000 70%);
                box-shadow: 0 0 0 calc(var(--sw) * .004) #151515; }
  .phone .glare { position: absolute; inset: 0; z-index: 2; pointer-events: none; border-radius: inherit;
                  background: linear-gradient(118deg, rgba(255,255,255,.16) 0%, rgba(255,255,255,0) 34%); }
  .phone .key { position: absolute; right: calc(var(--w) * -.011); width: calc(var(--w) * .016);
                border-radius: calc(var(--w) * .01);
                background: linear-gradient(90deg, #1E2024, #575B62 60%, #2B2E33); }
  .phone .key.power { top: 25%; height: 8%; }
  .phone .key.vol { top: 35%; height: 14%; }
`;

const STATUS_ICONS = `
  <svg viewBox="0 0 18 12"><path fill="currentColor" d="M1 9h2v3H1zM5 6.5h2V12H5zM9 4h2v8H9zM13 1h2v11h-2z"/></svg>
  <svg viewBox="0 0 16 12"><path fill="currentColor" d="M8 12 0 3.6A11.4 11.4 0 0 1 8 0a11.4 11.4 0 0 1 8 3.6z"/></svg>
  <svg viewBox="0 0 24 12"><rect x=".75" y=".75" width="19.5" height="10.5" rx="2.5" fill="none" stroke="currentColor" stroke-width="1.5"/><rect x="2.5" y="2.5" width="13" height="7" rx="1" fill="currentColor"/><rect x="21.5" y="4" width="1.75" height="4" rx=".8" fill="currentColor"/></svg>`;

/**
 * A phone mockup at (x, y) of width w. `zoom` > 1 enlarges the screen
 * contents inside the glass (focus on part of the app); `fx`/`fy` (0..1)
 * pick which point of the screen stays in view while zoomed.
 */
const phone = ({ img, x, y, w, rot = 0, z = 1, zoom = 1, fx = 0, fy = 0 }) => {
  const sw = w * (1 - 2 * 0.012 - 2 * 0.024);
  const tx = -(zoom - 1) * fx * 100;
  const ty = -(zoom - 1) * fy * 100;
  return `<div class="phone" style="--w:${w}px;--sw:${sw}px;left:${x}px;top:${y}px;transform:rotate(${rot}deg);z-index:${z}">
    <span class="key power"></span><span class="key vol"></span>
    <div class="bezel"><div class="screen">
      <div class="status"><span>09.41</span><span class="sys">${STATUS_ICONS}</span></div>
      <div class="view"><div class="zoom" style="transform:translate(${tx}%, ${ty}%) scale(${zoom})">
        <img class="shot" src="${screen(img)}">
      </div></div>
      <span class="cam"></span><span class="glare"></span>
    </div></div></div>`;
};

const page = (w, h, cls, body) =>
  `<!doctype html><html><head><meta charset="utf-8"><style>${BASE_CSS}</style></head>
   <body class="${cls}" style="width:${w}px;height:${h}px">${body}</body></html>`;

const copy = ({ x = 84, y = 120, w = 912, title, sub, size = 78, subSize = 36, tag = '', align = 'left' }) =>
  `<div class="copy" style="left:${x}px;top:${y}px;width:${w}px;text-align:${align}">
     ${tag}<h1 style="font-size:${size}px">${title}</h1>
     ${sub ? `<p style="font-size:${subSize}px">${sub}</p>` : ''}</div>`;

const PREMIUM_TAG = `<span class="tag premium">${icon('crown')}Premium</span>`;

const PW = 1080;
const PH = 1920;

// Each listing screenshot: one message, one or two phones. Phones are
// allowed to run off the canvas; the crop is part of the composition.
const SCREENS = [
  ['01-buat-surat-resmi', page(PW, PH, 'brand', `
    ${copy({ title: 'Bikin surat resmi dalam hitungan menit', sub: 'Pilih template, isi data, surat siap dipakai.' })}
    ${phone({ img: 'home', x: 150, y: 560, w: 780, rot: -4 })}`)],

  ['02-template-surat', page(PW, PH, 'light', `
    ${copy({ title: '200+ template surat siap pakai', sub: 'Sekolah, pekerjaan, desa, bisnis, keuangan, kesehatan, dan lainnya.' })}
    ${phone({ img: 'list-pekerjaan', x: 200, y: 600, w: 940, zoom: 1.2, fx: 0, fy: 0.06 })}`)],

  ['03-isi-data-surat', page(PW, PH, 'brand', `
    ${copy({ title: 'Isi data sekali, langsung masuk ke surat', sub: 'Isian yang dilewati tetap ditandai, jadi mudah dilengkapi nanti.' })}
    ${phone({ img: 'pilih-akun', x: 560, y: 720, w: 620, rot: 6, z: 1 })}
    ${phone({ img: 'form', x: 60, y: 640, w: 640, rot: -4, z: 2 })}`)],

  ['04-edit-surat', page(PW, PH, 'light', `
    ${copy({ title: 'Edit isi surat sesuka Anda', sub: 'Ubah kalimat, tebalkan, atau atur huruf sebelum disimpan.' })}
    ${phone({ img: 'editor', x: 90, y: 560, w: 1000, rot: -7, zoom: 1.4, fx: 0.04, fy: 0 })}`)],

  ['05-kop-surat', page(PW, PH, 'brand', `
    ${copy({ tag: PREMIUM_TAG, title: 'Kop surat instansi otomatis di atas surat', sub: 'Atur logo dan identitas sekali, pakai di surat mana pun.' })}
    ${phone({ img: 'kop-surat', x: 580, y: 780, w: 600, rot: 7, z: 1 })}
    ${phone({ img: 'detail-kop', x: 60, y: 720, w: 640, rot: -4, z: 2 })}`)],

  ['06-akun-surat', page(PW, PH, 'light', `
    ${copy({ title: 'Simpan data beberapa orang sekaligus', sub: 'Untuk diri sendiri, anak, atau rekan kerja. Tinggal pilih saat membuat surat.' })}
    ${phone({ img: 'akun-surat', x: 160, y: 620, w: 980, zoom: 1.25, fx: 0, fy: 0.08 })}`)],

  ['07-file-saya', page(PW, PH, 'brand', `
    ${copy({ title: 'Semua surat tersimpan, siap jadi PDF', sub: 'Buka lagi, ubah, bagikan, atau unduh kapan saja.' })}
    ${phone({ img: 'file-saya', x: 150, y: 600, w: 780, rot: 4 })}`)],

  ['08-preview-surat', page(PW, PH, 'light', `
    ${copy({ title: 'Lihat hasilnya sebelum dipakai', sub: 'Pratinjau surat lengkap dengan data contoh.' })}
    ${phone({ img: 'detail', x: 110, y: 560, w: 1000, rot: -3, zoom: 1.35, fx: 0.08, fy: 0.34 })}`)],
];

// ─── Feature graphic (1024 × 500) ───
const featureGraphic = () => page(1024, 500, 'brand', `
  <div class="copy" style="left:64px;top:92px;width:520px">
    <div style="display:flex;align-items:center;gap:18px">
      <img src="${LOGO}" style="width:80px;height:80px;border-radius:20px;box-shadow:0 8px 20px rgba(10,12,60,.3)">
      <div style="font-size:44px;font-weight:700;letter-spacing:-0.02em">Terator</div>
    </div>
    <h1 style="font-size:46px;margin-top:30px">Bikin surat resmi dalam hitungan menit</h1>
    <p style="font-size:22px;margin-top:16px">200+ template · Kop surat · Simpan PDF</p>
  </div>
  ${phone({ img: 'detail-kop', x: 600, y: 40, w: 300, rot: -8, z: 2 })}
  ${phone({ img: 'home', x: 790, y: 110, w: 280, rot: 7, z: 1 })}
`);

(async () => {
  const browser = await chromium.launch({ args: ['--enable-unsafe-swiftshader'] });
  const render = async (html, w, h, file) => {
    const p = await browser.newPage({ viewport: { width: w, height: h } });
    await p.setContent(html, { waitUntil: 'load' });
    await p.evaluate(() => document.fonts.ready);
    // Opaque PNG (Play Console rejects images with an alpha channel).
    await p.screenshot({ path: file, type: 'png', omitBackground: false });
    await p.close();
    console.log('wrote', path.relative(OUT, file));
  };
  const only = process.argv[2];
  for (const [name, html] of SCREENS) {
    if (only && !name.startsWith(only)) continue;
    await render(html, PW, PH, path.join(OUT, 'phone-screenshots', `${name}.png`));
  }
  if (!only || only === 'feature') {
    await render(featureGraphic(), 1024, 500, path.join(OUT, 'feature-graphic', 'feature-graphic.png'));
  }
  if (!only) {
    await render(
      `<!doctype html><style>*{margin:0}</style><img src="${LOGO}" style="display:block;width:512px;height:512px">`,
      512, 512, path.join(OUT, 'app-icon', 'app-icon-512.png'));
  }
  await browser.close();
})();
