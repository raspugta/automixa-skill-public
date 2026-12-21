# Statics (posts, carousels, posters, before/after cards)

- Build as HTML/CSS (fonts from `assets/fonts`), render with headless Chrome/Chromium:
  `chromium --headless --screenshot=out/X.png --window-size=1080,1350 file.html` (or Playwright).
- Sizes: post/carousel 1080x1350 · grid preview 1080x1440 · story/cover 1080x1920 · DP 1080x1080.
- Carousels: 1 idea per slide, slide 1 = hook, last slide = CTA + caption block facts; also export a PDF.
- Before/after card: their real profile (screenshot) next to the rebuilt one + 3 facts from their own content. No prices on it.
- Posters: only verified facts (keep a `facts.md` table: line on poster | source).
