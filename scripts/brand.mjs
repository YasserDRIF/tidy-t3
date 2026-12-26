// Replaces T3 Code's logo and name marks with this project's own, as T3's TRADEMARK.md asks of
// forks. Every edit must match, so a change upstream fails the build instead of shipping a logo.
//   node scripts/brand.mjs <t3code checkout>
import * as fs from "node:fs";
import * as path from "node:path";
import { fileURLToPath } from "node:url";

const NAME = "Tidy";
const TITLE = "Tidy T3 (unofficial)";
const checkout = path.resolve(process.argv[2] ?? ".");
const icons = path.join(path.dirname(fileURLToPath(import.meta.url)), "../icons");
const web = path.join(checkout, "apps/web");

function edit(file, ...changes) {
  const target = path.join(web, file);
  let text = fs.readFileSync(target, "utf8");
  for (const [from, to] of changes) {
    if (text.split(from).length !== 2) throw new Error(`${file}: expected one match of ${from}`);
    text = text.replace(from, () => to);
  }
  fs.writeFileSync(target, text);
}

// Three bars, drawn in the view box of the wordmark they replace.
const bar = (y, width) => `M22 ${y}H${15.5 + width}a6.5 6.5 0 0 1 0 13H22a6.5 6.5 0 0 1 0 -13Z`;
edit("src/components/t3WordmarkPath.ts", [
  /T3_WORDMARK_PATH =\s*"[^"]+"/.exec(
    fs.readFileSync(path.join(web, "src/components/t3WordmarkPath.ts"), "utf8"),
  )?.[0] ?? "T3_WORDMARK_PATH",
  `T3_WORDMARK_PATH =\n  "${bar(37, 87)}${bar(59, 62)}${bar(81, 38)}"`,
]);
edit(
  "src/components/sidebar/SidebarChrome.tsx",
  ['<T3Wordmark aria-label="T3"', "<T3Wordmark aria-hidden"],
  ['{"Code"}', `{"${NAME}"}`],
);
edit(
  "src/components/ui/standalone-page.tsx",
  ['aria-label="T3 Code"', `aria-label="${NAME}"`],
  [">Code</span>", `>${NAME}</span>`],
);
edit("vite.config.ts", ['baseName: "T3 Code"', `baseName: "${TITLE}"`]);
edit(
  "index.html",
  ['aria-label="T3 Code splash screen"', `aria-label="${NAME} splash screen"`],
  ['alt="T3 Code"', `alt="${NAME}"`],
);
edit(
  "public/manifest.webmanifest",
  ['"name": "T3 Code"', `"name": "${TITLE}"`],
  ['"short_name": "T3 Code"', `"short_name": "${NAME}"`],
);
for (const [icon, file] of [
  ["16.png", "favicon-16x16.png"],
  ["32.png", "favicon-32x32.png"],
  ["180.png", "apple-touch-icon.png"],
  ["192.png", "icon-192x192.png"],
  ["512.png", "icon-512x512.png"],
  ["favicon.ico", "favicon.ico"],
]) {
  fs.statSync(path.join(web, "public", file));
  fs.copyFileSync(path.join(icons, icon), path.join(web, "public", file));
}
console.log(`Branded as ${NAME}.`);
