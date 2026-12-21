# Automixa skill for Claude Code

`/automixa` - the Automixa studio assistant (Amritsar). It knows every client and the house rules, and makes reels,
posts, carousels, posters, captions and pitches.

## Install (one time)
```bash
git clone https://github.com/raspugta/automixa-skill-public.git
cd automixa-skill-public
bash setup.sh
```
That copies the skill to `~/.claude/skills/automixa`, installs ffmpeg / Python / Node / Chromium, the studio fonts,
and a Python env at `~/.cache/automixa-py`. Check anytime with `bash setup.sh --check`.

## Use
In Claude Code type:
- `/automixa` - it asks which client
- `/automixa abhyaas` · `/automixa marshall` · `/automixa unibrick` · `/automixa trucademy` · `/automixa veron`
- `/automixa dove` · `/automixa neelkamal` · `/automixa martizo` · `/automixa pitch` (new prospect)

Then give it the footage path / Drive link / text and say what you need. Every time, the skill first reads
`skills/automixa/CONTEXT.md` (master memory: who we are, packages, golden rules, QC) and then the client file.

## Layout
```
skills/automixa/
  SKILL.md            entry point + sub-skill router
  CONTEXT.md          master context, read every time data comes in
  clients/*.md        one file per client (sub-skills); a "Learned" section grows over time
  references/         reel pipeline, statics, pitch playbook
  templates/          new-client template
  assets/             fonts + Automixa mark
setup.sh              installer / checker
```
Updating: edit the files, `git pull` on the other machine, run `bash setup.sh` again.

Public copy: client phone numbers, addresses and deal terms are left out on purpose. The skill asks for them when it needs them.
