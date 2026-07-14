---
name: NekoAI
slug: nekoai
url: https://github.com/nucket/NekoAI
group: ai-companion
platform: macOS
distribution: github
pricing: free
price_usd: null
art_style: pixel-8bit
audio: false
ai: true
permissions: []
notch_mode: false
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# NekoAI

## Goal (in their words)
"The AI-powered desktop pet. Nostalgic soul, modern brain … Remember Neko chasing your cursor? NekoAI brings that magic back — but now your pet can actually talk, think, and help you." Neko + AI, explicitly.

## Primary features
- Animated sprite pets that roam the desktop.
- 8-direction cursor following & movement.
- AI chat via animated speech bubble.
- Persistent memory (remembers name, projects, preferences) in SQLite.
- Multi-provider AI: Claude, OpenAI, Gemini, NVIDIA NIM, Ollama (local).
- Dynamic mood: energy changes with time of day & idle time.
- Multiple pets: Classic Neko, Pingu, Pac-Man, BSD Daemon, Tabby, TIE Fighter.
- Pet house spawn point at bottom-right; click to bring pet home.
- Proactive nudges ("coding 90 min — take a break!").
- System tray: hide/show, switch pets, settings.
- Adjustable pet size (S/M/L/XL) with pixel-perfect scaling.
- Tunable AI response length (S/M/L/Custom, 32–4096 tokens).
- Zero-config onboarding (auto-detects Ollama).

## Platform & distribution
- Cross-platform (Windows / macOS / Linux) via Tauri + Rust + React + TypeScript.
- GitHub, open source. MIT.

## Pricing
- Free. Multi-provider AI (BYO key for cloud providers; Ollama for local).

## Where it sits in the landscape
The multi-provider AI Neko. The whole product is AI — "modern brain" is the entire pitch. Confirms the "AI desktop pet" sub-segment is crowded and developer-focused.

## Takeaway for MeowBuddy
- Multi-provider AI is the whole product here. There is no version of NekoAI without the AI. This is the purest example of Trap 2 in [synthesis.md](../../synthesis.md) — the pet is a chatbot wearing a Neko sprite.
- The "Nostalgic soul, modern brain" framing is the opposite of our bet. We keep the nostalgic soul and refuse the modern brain. Our cat is warm *because* it doesn't think; it just is.
- Their proactive nudge ("coding 90 min — take a break!") is exactly the productivity-agenda behavior we're not doing. Our cat might purr after a long session (empathy-purr, roadmap), but it never *tells you* to take a break. That's a key distinction: comfort signal vs instruction.
- The classic Neko lineage (cursor-follow) is alive here too — confirms the Neko nostalgia is a strong pull, but everyone who revives Neko bolts on AI. Our revival is the opposite: Neko's spirit (a small creature that lives on your screen) without the modern brain.
- Pet size S/M/L/XL (32–128px) is a useful sizing reference. Our pinned sprite at 48–96px sits in their M–L range — big enough to read the slow-blink, small enough to stay unobtrusive.
