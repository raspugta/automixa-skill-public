#!/usr/bin/env bash
# Automixa skill setup - installs/checks the tools the /automixa skill uses. Safe to run many times.
# Usage: bash setup.sh          (install skill + tools)
#        bash setup.sh --check  (only report what's missing)
set -u
CHECK=0; [ "${1:-}" = "--check" ] && CHECK=1
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="$HERE"; [ -d "$HERE/skills/automixa" ] && SKILL_SRC="$HERE/skills/automixa"
DEST="$HOME/.claude/skills/automixa"
VENV="$HOME/.cache/automixa-py"
ok(){ printf "  \033[32m✓\033[0m %s\n" "$1"; }; miss(){ printf "  \033[31m✗\033[0m %s\n" "$1"; MISSING=1; }
MISSING=0

if [ $CHECK -eq 0 ]; then
  echo "→ Installing skill to $DEST"
  mkdir -p "$HOME/.claude/skills"
  if [ "$SKILL_SRC" != "$DEST" ]; then rm -rf "$DEST"; cp -r "$SKILL_SRC" "$DEST"; fi
  ok "skill installed (type /automixa in Claude Code)"

  echo "→ System packages"
  if command -v apt-get >/dev/null; then
    sudo apt-get update -qq && sudo apt-get install -y -qq ffmpeg python3 python3-venv python3-pip nodejs npm chromium-browser fonts-noto 2>/dev/null \
      || sudo apt-get install -y -qq ffmpeg python3 python3-venv python3-pip nodejs npm chromium fonts-noto
  elif command -v brew >/dev/null; then
    brew install ffmpeg python node; brew install --cask chromium 2>/dev/null || true
  elif command -v winget >/dev/null; then
    winget install -e --id Gyan.FFmpeg; winget install -e --id Python.Python.3.12; winget install -e --id OpenJS.NodeJS
  else
    echo "  Install ffmpeg, python3, node and Chrome/Chromium manually."
  fi

  echo "→ Fonts"
  FD="$HOME/.local/share/fonts/automixa"; [ "$(uname)" = "Darwin" ] && FD="$HOME/Library/Fonts"
  mkdir -p "$FD" && cp "$SKILL_SRC"/assets/fonts/*.ttf "$FD"/ && (command -v fc-cache >/dev/null && fc-cache -f >/dev/null || true)
  ok "fonts copied to $FD"

  echo "→ Python env ($VENV)"
  python3 -m venv "$VENV" && "$VENV/bin/pip" install -q --upgrade pip && \
  "$VENV/bin/pip" install -q numpy scipy pyloudnorm soundfile pillow opencv-python-headless rembg onnxruntime openai-whisper \
    && ok "python packages" || miss "python packages (see errors above)"
fi

echo "→ Check"
for t in ffmpeg ffprobe python3 node npx; do command -v $t >/dev/null && ok "$t" || miss "$t"; done
(command -v chromium || command -v chromium-browser || command -v google-chrome) >/dev/null && ok "chrome/chromium (statics)" || miss "chrome/chromium (statics)"
command -v blender >/dev/null && ok "blender (optional 3D shots)" || echo "  - blender not found (optional: only for 3D shots)"
[ -x "$VENV/bin/python" ] && ok "python env $VENV" || miss "python env (run: bash setup.sh)"
[ -f "$DEST/SKILL.md" ] && ok "/automixa skill installed" || miss "/automixa skill (run: bash setup.sh)"
echo "Remotion is installed per project: npm i remotion @remotion/cli react react-dom"
[ $MISSING -eq 0 ] && echo "All set." || echo "Some tools are missing - see ✗ above."
