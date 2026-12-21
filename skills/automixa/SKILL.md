---
name: automixa
description: Automixa studio (Amritsar digital marketing studio, @automixa.hq) - make reels, posts, carousels, posters, captions, pitches and before/after cards for Automixa's clients. Sub-skills per client - abhyaas, marshall, unibrick, trucademy, veron, dove, neelkamal, martizo - plus `pitch` for a new prospect. Use whenever the user types /automixa (with or without a client name), mentions any of these clients, hands over footage/data/a brief for one of them, or asks for Automixa content - even if they don't say "skill".
argument-hint: "[abhyaas | marshall | unibrick | trucademy | veron | dove | neelkamal | martizo | pitch]"
---

# /automixa - Automixa studio assistant

**Step 0, EVERY time (no exceptions):** read [CONTEXT.md](CONTEXT.md) before you touch any data the user gives you.
It is the studio's memory: who Automixa is, house rules, the facts-only policy, file naming and the QC list.
Then read the client file for the sub-skill (table below). If the user gives new data (footage, captions, a brief,
numbers), read it *through* CONTEXT.md: decide which client it belongs to, which deliverable it is, and which facts
are confirmed vs need checking.

## Sub-skills (pick from `$ARGUMENTS`)

| Argument (loose forms OK) | Client | File |
|---|---|---|
| `abhyaas`, `abhyas`, `abhyaas-institute` | Abhyaas Institute of Learning (XI-XII Commerce) | [clients/abhyaas.md](clients/abhyaas.md) |
| `marshall`, `marshal`, `mi` | Marshall Institutes (IIT-JEE / NEET / NDA / PPMET) | [clients/marshall.md](clients/marshall.md) |
| `unibrick`, `unibricks`, `ub` | UniBrick Industries Group (bricks, blocks, pavers) | [clients/unibrick.md](clients/unibrick.md) |
| `trucademy`, `tru` | TruCademy Amritsar (coaching, prospect) | [clients/trucademy.md](clients/trucademy.md) |
| `veron`, `veyron` | Veron Institute (NDA / scholarship coaching, prospect) | [clients/veron.md](clients/veron.md) |
| `dove`, `dove-travels` | Dove Travels (travel agency, prospect) | [clients/dove-travels.md](clients/dove-travels.md) |
| `neelkamal` | Neelkamal (jewellery product reels) | [clients/neelkamal.md](clients/neelkamal.md) |
| `martizo` | Martizo Media (partner agency) | [clients/martizo.md](clients/martizo.md) |
| `pitch`, `new`, `prospect` | Any new business | [references/pitch-playbook.md](references/pitch-playbook.md) |

No argument → ask which client with AskUserQuestion (top 4: Abhyaas, Marshall, UniBrick, New prospect; "Other" covers the rest).
A client not in the table → treat it as `pitch` and create `clients/<name>.md` from [templates/client.template.md](templates/client.template.md)
once you've learned its facts, so next time it is a sub-skill too.

## Order of work - questions first, then make

1. Read CONTEXT.md, then the client file.
2. Ask the brief questions in ONE numbered message (CONTEXT.md §4). Don't render until you have the footage/data and the deliverable type.
3. Run `bash ~/.claude/skills/automixa/setup.sh --check` once per session; it says what tool is missing.
4. Make it, following [references/reel-pipeline.md](references/reel-pipeline.md) for video and [references/statics.md](references/statics.md) for posts/carousels/posters.
5. QC (CONTEXT.md §7), then deliver: file paths, the Instagram caption (client format), and anything that still needs the client's confirmation.
6. If you learned a new **confirmed** fact about the client (new phone, batch, offer, logo file), append it to that client's file under "Learned" with the date and source.
