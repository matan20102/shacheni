// Draws the NAYBOR app icon and writes every size the Android app, the iOS
// project and the website need. The drawing is code, so a change of colour or
// shape is one edit here followed by one run.
//
//   npm install sharp          (anywhere; it is not a dependency of the app)
//   node tool/icon/make_icons.mjs            from the app folder
//   node tool/icon/make_icons.mjs previews <folder>   only the variations, for comparing
//
// VARIANT picks the drawing: 'heart' (one building, a heart for a window),
// 'neighbors' (two buildings) or 'light' (teal building on a light background).
import fs from 'node:fs';
import path from 'node:path';
import sharp from 'sharp';

const VARIANT = 'heart';

const teal = '#066E7A', tealLight = '#0E93A1', tealDeep = '#04525C';
const coral = '#E2836A', white = '#FFFFFF', paper = '#F4FAFA';
// Material "favorite" outline, drawn in a 24x24 box.
const heartPath = 'M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z';
const heart = (cx, cy, size, fill) =>
  `<path transform="translate(${cx - size / 2} ${cy - size / 2}) scale(${size / 24})" d="${heartPath}" fill="${fill}"/>`;
// A block with a rounded top and nearly square feet.
const block = (x, y, w, h, top, fill, opacity = 1) =>
  `<path d="M${x} ${y + h}V${y + top}a${top} ${top} 0 0 1 ${top}-${top}h${w - 2 * top}a${top} ${top} 0 0 1 ${top} ${top}v${h - top}z" fill="${fill}" fill-opacity="${opacity}"/>`;
const pane = (x, y, s, fill) => `<rect x="${x}" y="${y}" width="${s}" height="${s}" rx="${s * 0.22}" fill="${fill}"/>`;

const backgrounds = {
  heart: `<linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="${tealLight}"/><stop offset=".55" stop-color="${teal}"/><stop offset="1" stop-color="${tealDeep}"/></linearGradient>`,
  neighbors: `<linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="${tealLight}"/><stop offset=".55" stop-color="${teal}"/><stop offset="1" stop-color="${tealDeep}"/></linearGradient>`,
  light: `<linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#FFFFFF"/><stop offset="1" stop-color="#D6ECEF"/></linearGradient>`,
};
export const backgroundColor = { heart: teal, neighbors: teal, light: paper };

// The drawing alone, on a 1024 canvas, centred on (512, 512).
function glyph(variant) {
  if (variant === 'neighbors') {
    const hole = '#0A7C89';
    return [
      block(238, 248, 300, 540, 56, white),
      pane(292, 314, 78, hole), pane(406, 314, 78, hole),
      pane(292, 432, 78, hole), pane(406, 432, 78, hole),
      pane(292, 550, 78, hole), pane(406, 550, 78, hole),
      block(578, 478, 216, 310, 48, white, 0.82),
      pane(618, 536, 58, hole), pane(696, 536, 58, hole),
      `<path d="M650 788V690a36 36 0 0 1 72 0v98z" fill="${hole}"/>`,
      heart(686, 356, 168, coral),
    ].join('');
  }
  const body = variant === 'light' ? teal : white;
  const hole = variant === 'light' ? '#EAF6F7' : '#0A7C89';
  return [
    block(322, 240, 380, 548, 68, body),
    pane(380, 312, 96, hole),
    heart(596, 362, 132, coral),
    pane(380, 448, 96, hole), pane(548, 448, 96, hole),
    `<path d="M462 788V654a50 50 0 0 1 100 0v134z" fill="${hole}"/>`,
  ].join('');
}

// scale shrinks the drawing around the centre (launchers crop the edges).
// The drawing fills the tile comfortably at 1.18; smaller values leave margin.
export function svg(variant, { scale = 1.18, background = true, round = 0 } = {}) {
  const t = `translate(512 512) scale(${scale}) translate(-512 -512)`;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024">
<defs>${backgrounds[variant]}</defs>
${background ? `<rect width="1024" height="1024" rx="${round}" fill="url(#bg)"/>` : ''}
<g transform="${t}">${glyph(variant)}</g></svg>`;
}

const png = (source, size, file, { flatten } = {}) => {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  let image = sharp(Buffer.from(source), { density: 72 }).resize(size, size);
  if (flatten) image = image.flatten({ background: flatten });
  return image.png().toFile(file);
};

if (process.argv[2] === 'previews') {
  const out = process.argv[3] ?? '.';
  for (const v of ['heart', 'neighbors', 'light']) {
    fs.mkdirSync(out, { recursive: true });
    fs.writeFileSync(path.join(out, `${v}.svg`), svg(v, { round: 230 }));
    await png(svg(v, { round: 230 }), 512, path.join(out, `${v}.png`));
    await png(svg(v), 48, path.join(out, `${v}-48.png`));
  }
} else {
  const v = VARIANT, full = svg(v), bg = backgroundColor[v];
  // Android: plain icons for old launchers, and a foreground for adaptive icons
  // (the launcher crops to its own shape, so the drawing keeps to the middle).
  const res = 'android/app/src/main/res';
  const densities = { mdpi: 1, hdpi: 1.5, xhdpi: 2, xxhdpi: 3, xxxhdpi: 4 };
  for (const [name, k] of Object.entries(densities)) {
    await png(svg(v, { round: 200 }), 48 * k, `${res}/mipmap-${name}/ic_launcher.png`);
    await png(svg(v, { scale: 0.72, background: false }), 108 * k, `${res}/mipmap-${name}/ic_launcher_foreground.png`);
  }
  // iOS: square, no transparency; the system rounds the corners.
  const ios = 'ios/Runner/Assets.xcassets/AppIcon.appiconset';
  for (const image of JSON.parse(fs.readFileSync(`${ios}/Contents.json`, 'utf8')).images) {
    const size = Math.round(parseFloat(image.size) * parseInt(image.scale));
    await png(full, size, `${ios}/${image.filename}`, { flatten: bg });
  }
  // Website: tab icon, home-screen icons, and "maskable" ones with extra margin.
  await png(svg(v, { round: 200 }), 32, 'web/favicon.png');
  for (const size of [192, 512]) {
    await png(svg(v, { round: 200 }), size, `web/icons/Icon-${size}.png`);
    await png(svg(v, { scale: 0.92 }), size, `web/icons/Icon-maskable-${size}.png`, { flatten: bg });
  }
  await png(full, 180, 'web/icons/apple-touch-icon.png', { flatten: bg });
  fs.writeFileSync('tool/icon/naybor-icon.svg', full);
  console.log(`icon '${v}' written`);
}
