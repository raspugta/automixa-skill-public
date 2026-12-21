# Reel pipeline (how Automixa reels are built)

1. **Intake**: copy source to `raw/source.mp4`; `ffprobe` it. WhatsApp sources are ~576x1024 - upscale with Lanczos, cap punch-ins ~1.85x.
2. **Proxy + grade** (`scripts/proxy.sh`): `ffmpeg -vf "hqdn3d,scale=1080:1920:flags=lanczos,eq=...,curves=..."` → 1080x1920 30 fps H.264 in `public/clips/`.
3. **Transcribe**: Whisper large-v3 per speech chunk (single passes skip stretches) → `work/words.json`; hand-correct to Hinglish/Punjabi.
4. **Plan** (`scripts/plan.py`): shots, in-points, cuts (pauses >= 0.3 s, repeats, false starts, tangents), on-screen copy, SFX hits → `src/timeline.json`.
5. **Mattes**: MODNet / rembg person cut-outs so big type sits BEHIND the speaker.
6. **Audio** (`scripts/audio.py`): DeepFilterNet/denoise voice, EQ + compression, original synth score (numpy/scipy), duck ~8 dB under voice,
   normalise to -14 LUFS (pyloudnorm) → `public/mix.wav`, plus `work/sfx_only.wav` for the `_no_music` version.
7. **Render**: Remotion (`npx remotion render <comp> out/X_Reel.mp4`); optional Blender shots rendered to PNG sequences first.
8. **Exports**: master, `_upload` (`ffmpeg -c:v libx264 -crf 20 -movflags +faststart`), `_no_music`, `_PREVIEW` (watermark), cover jpg, caption.txt.
9. Write the piece's README (beat table with seconds, facts + sources, rebuild command).
