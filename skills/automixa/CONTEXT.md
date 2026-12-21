# Automixa - master context (read every time data comes in)

## 1. Who we are
- **Automixa** - digital marketing studio, Amritsar, Punjab. Instagram **@automixa.hq**. Website https://raspugta.github.io/automixa/
- What we do: reels (vertical 9:16, 1080x1920), posts/carousels (4:5, 1080x1350), posters, profile makeovers
  (DP, highlights, 9-grid), websites, Meta lead ads, WhatsApp auto-reply, pitches with before/after cards.
- Brand look: ink `#111111`, orange `#FF4A1C`, paper `#F3EFE9`; fonts Unbounded (display), Instrument Serif (italic accents),
  Instrument Sans / Archivo (body), JetBrains Mono (labels). Fonts ship in `assets/fonts/` of this skill.

## 2. Packages (studio rate card)
| Package | Price | What |
|---|---|---|
| Lead Engine (lead with this) | ₹25,000/month, 3 months | 12-16 reels, 6 posts, shoot day(s), Meta lead ads (ad budget paid to Meta by client), WhatsApp auto-reply + lead sheet, Google Business Profile, monthly/weekly report |
| Reel Engine (fallback) | ₹15,000/month | 10 reels + 4 posts, 1 shoot day, no ads |
| Website add-on | ₹15,000-20,000 one-time | homepage, products, WhatsApp button (free with 3 months Lead Engine) |
Running clients may be on different deals - ask the user. Ad money is ALWAYS paid by the
client directly to Meta - Automixa never handles or marks up ad money. All content belongs to the client.

## 3. Golden rules (apply to every piece)
1. **Facts only.** Every name, phone, address, batch, price, result or stat on screen must come from the client's own
   posts/bio/website/brief or this skill's client file. Never invent toppers, student counts, years, fees, "limited seats".
   If it's missing, leave it off and list it under "needs confirmation".
2. **Spelling of names is sacred** (people, places, Gurmukhi). Ask if unsure. Get Gurmukhi proofread by a native speaker.
3. **Nothing in front of the speaker's face.** Big type goes *behind* the person (cut-out matte); cards sit below the chin.
4. **Their footage, our design.** No stock clips with other brands, no Bollywood film clips, no copyrighted songs baked in.
   Use an original/synth score and also export a `_no_music` version so they can add an Instagram trending sound.
5. **Hook in the first second.** Face/voice from frame 0, payoff-first cold opens, trim pauses >= 0.3-0.45 s, cut repeats and false starts.
6. **Captions in their language as spoken** - hand-corrected Hinglish (romanised) or Punjabi; keep their words, fix ASR errors.
7. **Prospects get watermarked previews** ("SAMPLE EDIT · AUTOMIXA" / "DRAFT · AUTOMIXA") until they pay or approve.
8. Never reuse one client's material, plans or ideas for a competitor.
9. Logos we redrew are concepts: ask for the master logo file before anything goes live.

## 4. Brief questions (ask in ONE numbered message)
1. Which client and which deliverable (reel / post / carousel / poster / caption only / pitch)?
2. Footage or data: path on disk or Drive link. Which day/clip?
3. The one idea or line this piece must land (hook)? Any reference reel?
4. Must-include / must-not-include (offers, dates, people, phone numbers)?
5. Language of captions (Hinglish / Hindi / Punjabi / English) and music (original score + `_no_music`, default).
Missing non-critical answers → propose a sensible default instead of asking again.

## 5. Reading data the user hands over
- **Footage** → probe it (`ffprobe`), note length/resolution/fps, transcribe (Whisper large-v3, per speech chunk), find the hook line.
- **Caption/brief text** → extract facts into a table: fact | source | confirmed? Only confirmed facts go on screen.
- **Screenshots of a profile** → counts, bio, highlights, last post date; these feed before/after cards and pitches.
- **Numbers/tracker rows** → update the client file's "Learned" section or the outreach tracker; never overwrite older facts silently.

## 6. File naming and outputs
Work folder per piece: `<client>/<piece-slug>/` with `raw/ ref/ scripts/ src/ public/ work/ out/` and a `README.md`
(what was made, the beat table, sources of every fact, how to rebuild).
Outputs in `out/`, named `<Client>_<Topic>_<Type>`:
- `X_Reel.mp4` master · `X_Reel_upload.mp4` (H.264 CRF 20, `+faststart`) · `X_Reel_no_music.mp4` · `X_Reel_PREVIEW.mp4` (watermark)
- `X_Cover.jpg` (reel cover, 1080x1920, readable in the 1080x1440 grid crop) · `caption.txt`
- Posts `X_Post<Name>.png` 1080x1350; carousels `carousel-<slug>/1..n.png` + PDF.

## 7. QC before delivering
- [ ] Every on-screen fact traceable to a source; phone numbers and handle match the client file
- [ ] Names / Gurmukhi spelled right; no dates on screen unless asked
- [ ] Nothing covers the face; text inside safe area (top 220 px and bottom 380 px kept clear of key text)
- [ ] Loudness -14 LUFS, voice clear over music (duck ~8 dB), no clipping
- [ ] Cover + caption (client's caption block + hashtags) delivered; `_no_music` and `_upload` versions exported
- [ ] Preview watermarked if the client hasn't approved/paid
