# BAGARI STUDIO: the site

Bilingual (Georgian / English) site for a Tbilisi design studio that makes
brands, websites and design. Static: no build step, no framework, no package
manager. Plain HTML, one stylesheet, one script. Deploys to GitHub Pages.

Owner: Erekle Tabagari, designer, developer and illustrator. He works on
Windows and reviews changes visually, usually by sending an annotated
screenshot. Read the annotation as the spec.

## Current state

The `rebrand` branch is a complete redesign on the November 2026 brandbook:
green homepage, off-white inner pages, Helvetica, the brush mark. The live
site is still a holding page on `main` of the public repo; `rebrand` forked
from before that page, so merging it into `main` needs care.

- `main` (public repo): the holding page.
- `rebrand`: the redesign.
- `archive/v1-black-label`: the v1 site, kept for reference.

`docs/PROJECT-CONTEXT.md` is the long handover. Its v2 sections (Redprint
ground, Futura, plates) are history now; the rebrand section at its top is
current.

**Pages:** `index.html` (home), `services.html` (what each service includes,
no prices), `start.html` (the enquiry form), `drawings.html`, `privacy.html`,
`work/biomi.html`, `404.html`. Font Finder (`tools/`, `work/font-finder.html`)
is built but deliberately unlinked from the site and left out of the sitemap
for now. Its pages come from the Font Finder repo's own template.

**Three slots stay empty until they are real.** Never fill them with anything
invented:

- The measured result under each project: one real number per case. The
  `.work-result` style exists and a comment marks where the row goes back.
- An About page: the copy is still being written. "About" links to the
  Studio section on the home page until then.
- Prices: the services page lists what each service includes and says the
  price follows a short brief.

**Publishing stamps a cache tag.** `Update Website.bat` does this. If you
publish any other way, put a fresh `?v=` on the `css/style.css` and
`js/main.js` links yourself.

## The brandbook, as the code uses it

**Colour.** Four colours only, plus tints of green. Phthalo green `#0E3B33`
leads (the mark, bands, covers); slate black `#1D2124` for text and dark
grounds; off-white `#F1EEE7` is the page; Bagari red `#CB3534` for the one
main action per page and nothing else. Never red on green (2.42:1), never
green on slate (1.31:1).

Components never use a raw colour. They read surface roles (`--surface`,
`--text`, `--muted`, `--line`, `--kicker`, `--mark`, `--link`, `--primary-*`,
`--cta-*`, `--tone`). A section changes ground with a class: `.ground-green`,
`.ground-slate`, `.ground-paper`. The slate edition is the whole page behind
the theme switch; the OS preference is deliberately not consulted. On green
the main action is the off-white button; the red one appears on off-white.

The header takes the ground of the section under it (`main.js` writes
`html[data-header]`). A page whose top is green says `data-header="green"`
in its `<html>` tag so the first paint is right without JS.

**Type.** Helvetica for everything: "Bagari Helvetica" (Helvetica Neue LT
GEO 55 and 75) for Latin and Mkhedruli, self-hosted ahead of the Monotype web
licence, which must be bought before the site goes public. That file has no
Mtavruli, so Mtavruli falls through to Noto Sans Georgian. Roman and Bold
only, no italics, no fake bold. Scale tokens: `--t-display`, `--t-h1`,
`--t-h2`, `--t-sub`, `--t-body`, `--t-small`, `--t-label`.

**Grid and spacing.** 12 columns, 1280 content, 24 gutter, 80 margins; phones
4 columns, 16 margins. Spacing from the 8 · 16 · 24 · 40 · 48 · 72 scale
(`--s-2` … `--s-7`): the brandbook's 64 and 104 were tightened to 48 and 72
(Erekle's call, November 2026), and the section rhythm `--sec` runs 40 to 64. Focus ring 2 px.

**Round corners, not the brandbook's radius 0.** Erekle's call (November
2026): every box on the page is rounded. `--r-sm` (8 px) for controls
(buttons, fields, switches, chips), `--r-lg` for pictures and cards (the
work plates); the boxed pictograms are rounded in the sprite too.
Full-bleed grounds (bands, header, gallery stage) stay square. The notch
stays on buttons and active fields, clear of the corners.

**Elements in use.** The notch (E7) on every button and active field, the
foot cut (E2)
as list bullets, one brush rule (E6) per page, the supercrop (E4) in inner
page heads, the rosette (P2) on green, 48-unit pictograms. The generated
ones live in `brand/elements/`.

**Motion.** Scroll-driven, never scroll-hijacked: no smooth-scroll library.
JS writes `--p` (0 to 1) onto `[data-scrub]` elements and `--vel` onto the
root; CSS decides what they mean. Headlines wipe up 80 ms apart, blocks rise
20 px, the eye follows the pointer and blinks, the marquee leans with scroll
speed, the rosette and supercrop turn a few degrees, the mark paints itself
on once per visit, and pages change under a green wipe (560 ms). One curve
for everything: `cubic-bezier(0.16, 1, 0.3, 1)`. All of it is inert without
JS and under `prefers-reduced-motion`.

## Traps that have already cost time

**Georgian caps.** Mtavruli (U+1C90 to 1CBF) is typed directly into the
markup, never produced with `text-transform`. Chrome maps Mtavruli back down
to Mkhedruli under `text-transform: uppercase`, so every uppercasing rule
must exempt Georgian; the stylesheet does it once for `.l.ka` and
`[lang="ka"]`. Mtavruli for short headings and labels only, never sentences.

**`:lang()` matches everything on the page.** Place a pair of scripts with
`[lang="en"]` / `[lang="ka"]` attribute selectors: `:lang(en)` also matches
every child of an English page. (The section label bars, E5, are gone from
the site.)

**Preview over HTTP, never `file://`.** The drawings, the mark and the
pictograms are CSS masks and SVG sprites, which are blocked over `file://`.
Use the "bagari" config in `.claude/launch.json`. Its server has no folder
index: open `/ka/index.html`, not `/ka/`.

**Full-page screenshots need the reveals off.** Sections below the fold sit
at `opacity: 0` until scrolled to. Headless Chrome with
`--force-prefers-reduced-motion` shows everything at rest. Do not use a very
tall window for phone captures: the hero is sized in `svh`.

**The Georgian twins are generated.** `build-ka.ps1` writes `ka/<page>` from
each source page. It swaps the `<html>` language attributes, strips the
English spans, and makes asset paths absolute while keeping `#fragments`
(the pictogram sprite needs them). Edit the source pages, never `ka/`. A new
page must be added to its `$pages` list.

**Never commit the font sources.** `brand/type/` ships subsetted `.woff2`
only. The licensed `.otf` / `.ttf` originals stay out of the tree;
`.gitignore` covers them.

## Conventions

**Bilingual.** Every string is two spans: `<span class="l en">…</span><span
class="l ka">…</span>`. `html[data-lang]` decides which shows. A change to
Georgian copy must be made to English too, and the reverse. Georgian is
written natively, not translated word for word.

**Tone.** Short sentences, one idea each. "You" and "we", never "the
client". No "best", "revolutionary", "world-class".

**No em dashes in the copy**, either language.

## Verifying a change

There are no tests. Verification is visual and measured:

- Serve over HTTP and check at 360 / 390 / 430 / 768 / 1024 / 1440.
- Both languages. Georgian runs roughly 12% longer and is what breaks
  layouts (a single long Mtavruli word can outgrow a phone: see `.case-title.fit`).
- Both editions.
- Nothing overflows horizontally (`scrollWidth` vs viewport), every resource
  loads, and the console is clean. Turnstile on `start.html` errors on
  `localhost` (110200); that is the site key refusing the domain, not a bug.
