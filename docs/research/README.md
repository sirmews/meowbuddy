---
title: MeowBuddy Market Research
purpose: Competitive landscape, gap analysis, and differentiation strategy for the MeowBuddy menu-bar cat app.
last_updated: 2026-07-14
status: living-document
maintainer: nav
---

# MeowBuddy — Market Research

## What this is
The strategy reference for MeowBuddy. It holds the competitive landscape, the gap analysis, the differentiation strategy, and the risks. The product/build plan (`docs/../plan`, managed via the `create_plan`/`edit_plans` tools) is the *what we build*; this is the *why we build it this way*.

## Directory map
```
docs/research/
├── README.md              # this file — index + YAML schema
├── synthesis.md            # the gap, the three traps, the five differentiators
├── risks.md                # structured risk register (likelihood / impact / mitigation)
├── pricing-context.md      # pricing landscape + $3.99 justification
├── competitors/
│   ├── productivity/       # pet = Pomodoro mascot
│   ├── ai-companion/       # pet = chatbot wearing a sprite
│   ├── nostalgic/          # pet = decorative desktop mascot
│   └── emotional/          # adjacent: mobile/web emotional pets (not menu bar)
```

## YAML front matter schema
Every competitor file starts with a front matter block. Fields:

```yaml
---
name: CuteCompanion              # canonical product name
slug: cutecompanion              # kebab-case, matches filename
url: https://...                 # primary source URL
group: nostalgic                 # productivity | ai-companion | nostalgic | emotional
platform: macOS                  # macOS | Windows | Linux | Web | iOS | Android | cross
distribution: app-store          # app-store | dmg | github | itch | steam | lemon-squeezy | web | play-store
pricing: paid                    # free | free-tip | paid | freemium | free-iap | free-byo-key
price_usd: 3.99                  # numeric headline price, null if N/A
art_style: pixel-8bit            # pixel-8bit | pixel-32bit | photoreal | live2d | vrm | vector
audio: false                     # whether the app ships audio/sound effects
ai: false                        # requires AI/LLM provider or local model
permissions: []                  # macOS perms required beyond sandbox, e.g. [accessibility, screen-recording]
notch_mode: false                # uses MacBook notch as a placement
relevance: direct                 # direct | adjacent | reference
closest_competitor: true          # true only for the single most direct competitor
last_verified: 2026-07-14
---
```

Field semantics:
- `relevance: direct` — ships on macOS menu bar and competes for the same user. `adjacent` — same emotional job, different platform/model. `reference` — heritage or boundary case (e.g. Desktop Goose).
- `closest_competitor: true` — set on exactly one file. Currently `cutecompanion`.
- `audio`, `ai`, `notch_mode` — booleans we use to find the gap (e.g. "menu-bar + audio + no-AI" is empty).
- `permissions` — empty list means sandbox-only, no extra grants. This is a moat signal for us.

## File index

### Top-level
- `synthesis.md` — the gap analysis and the five differentiators. Read this first after the README.
- `risks.md` — what could go wrong with our positioning, and how we mitigate.
- `pricing-context.md` — the pricing landscape and why $3.99.

### Competitors — productivity (pet = Pomodoro mascot)
- `competitors/productivity/mac-pet.md` — the incumbent; notch + Pomodoro + streaks; $9.99.
- `competitors/productivity/desktop-pet-choscor.md` — photoreal cat/dog; free + tip.
- `competitors/productivity/pixel-pet.md` — $1.99 pixel friends; the price floor.
- `competitors/productivity/dockling.md` — native Shimeji replacement; photo-to-pet; $2.99.

### Competitors — AI companion (pet = chatbot wearing a sprite)
- `competitors/ai-companion/nyang.md` — Swift/SpriteKit cat; closest technical blueprint; AI-heavy.
- `competitors/ai-companion/tiny-roommate.md` — "just purrs, not productive" tagline; AI + screen-aware.
- `competitors/ai-companion/pet-mochi.md` — simulation-first, optional Ollama; mood glyphs.
- `competitors/ai-companion/mochi-pet-itchio.md` — feature-bloated Tamagotchi+AI; scope negative reference.
- `competitors/ai-companion/nekoai.md` — multi-provider AI Neko; Tauri+Rust.
- `competitors/ai-companion/deskcat.md` — companion + focus guard + timeline; maximalist.
- `competitors/ai-companion/sato.md` — screenshot+question → Claude; screen-reading pet.
- `competitors/ai-companion/codogotchi.md` — pet reacts to coding-agent lifecycle; dev niche.
- `competitors/ai-companion/desktop-ai-companion.md` — Windows AI overlay; Live2D/VRM; out of scope.
- `competitors/ai-companion/project-neko.md` — Steam AI soulmate platform; different category.

### Competitors — nostalgic (decorative desktop mascot)
- `competitors/nostalgic/cutecompanion.md` — **closest competitor; already on App Store with our words.**
- `competitors/nostalgic/screenpets.md` — roaming dragon/nyan/ghost; SwiftUI; roadmap lists what we ship in v1.
- `competitors/nostalgic/neko-menu-bar-kitten.md` — classic Neko revived; cursor-follow only.
- `competitors/nostalgic/desktop-goose.md` — chaotic-evil goose; the intrusiveness boundary.
- `competitors/nostalgic/shimeji.md` — legacy Java mascot; install-friction reference.

### Adjacent — emotional (mobile/web, not menu bar)
- `competitors/emotional/unimo.md` — emotional-resilience pet; chat-based; owns the language.
- `competitors/emotional/emmy-blueheart.md` — anxiety support pet; 500K+ mobile downloads.
- `competitors/emotional/finch.md` — self-care pet; massive mobile market proof.

## How to use this
- **Planning a feature?** Check `synthesis.md` to confirm it serves a differentiator; check `risks.md` for traps.
- **Pricing decision?** `pricing-context.md`.
- **"Is X already doing Y?"** Grep the YAML front matter across `competitors/` (e.g. `audio: true` and `ai: false` and `platform: macOS`).
- **Updating a competitor?** Edit its file, bump `last_verified`, and update `README.md` last_updated if the finding changes the synthesis.

## Change log
- 2026-07-14: Initial split from single-file `docs/competitors.md` into structured `docs/research/` tree.
