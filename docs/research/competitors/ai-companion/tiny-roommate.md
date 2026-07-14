---
name: TinyRoommate
slug: tiny-roommate
url: https://github.com/ryannli/tiny-roommate
group: ai-companion
platform: macOS
distribution: github
pricing: free
price_usd: null
art_style: pixel-8bit
audio: false
ai: true
permissions: [screen-recording]
notch_mode: false
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# TinyRoommate

## Goal (in their words)
"An AI pet that lives on your desktop … Every AI wants to make you productive — this one just purrs." Tagline is nearly identical to MeowBuddy's pitch.

## Primary features
- Small cat appears on desktop; walks, sits, yawns.
- Speech bubbles every few minutes — random ("~♪") or "relevant" ("you've been coding since 9am... take a break?").
- **Screen-aware** — sees what you see (Screen Recording permission); knows if you're coding, designing, or doom-scrolling.
- Persistent memory in plain Markdown files (me-journal, owner-memory, owner-perceptions, owner-timeline).
- Personality: sassy / chill / philosophical, configurable via `config.md`.
- **Feelings: pet it → purrs; ignore it → it gets a little sad.** Notices when you're around.
- Diary in Markdown.
- 100% local.
- Characters (tabby, golden retriever, blue buddy, schnauzer, tuxedo, coco) or custom spritesheet.
- Interactions: hold→purr, click→reaction, double-click→chat, drag→move, right-click→settings.

## Platform & distribution
- macOS only (Windows/Linux on roadmap). Tauri + Vanilla JS + Claude Code / Gemini CLI for the AI brain.
- GitHub, open source. 36★, 15 forks.

## Pricing
- Free (BYO Claude Code / Gemini CLI).

## Where it sits in the landscape
The most direct **positioning** overlap with MeowBuddy — the tagline is almost our pitch. But the execution undercuts the tagline: it's screen-aware and AI-driven, so "just purrs" is contradicted by "sees what you see and comments on it."

## Takeaway for MeowBuddy
- **Validates that "just purrs, not productive" resonates** — 36★ and forked on a brand-new repo is real signal for a niche OSS project. The audience for the framing exists.
- **The tagline is taken in the OSS/Tauri world.** We should not use their exact line. We live the spirit more purely by dropping the screen-awareness and the AI entirely — their "just purrs" is undercut by the chatbot/privacy machinery; ours won't be.
- **Neglect-makes-it-sad is the opposite of our no-guilt stance.** "Ignore it → it gets a little sad" is exactly the mechanic [synthesis.md](../../synthesis.md) §3 calls out as manufacturing obligation. TinyRoommate is the cleanest example of the pattern we're differentiating against.
- Screen Recording permission is a hard privacy sell for a "comfort" app. Our zero-permissions stance is a real differentiator here — a user who wants "just purrs" but bounces off granting screen-recording to a cat app is our user.
- Their Markdown-file memory + diary is a genuinely lovely touch for the OSS audience, but it's homework — the user has to care about the files. We keep state invisible and automatic.
