---
name: Pet Mochi
slug: pet-mochi
url: https://github.com/cskwork/pet-mochi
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

# Pet Mochi

## Goal (in their words)
"Most AI companions are chatbots wearing a mascot. Most virtual pets are cute shells with no memory. Mochi is a deliberate middle path." The README's own category critique mirrors ours.

## Primary features
- **Simulation-first:** a deterministic local simulation drives mood, needs, movement, sleep, and idle behavior every 3 seconds — no network, no LLM required for the core experience.
- 14 hand-drawn sprite states: idle / walk / run / sleep / jump / sit / look-cursor / hide / celebrate / eat / yawn / roll / blush.
- **Mood glyphs:** 🍡 hungry, … bored, ♡ lonely, ? curious — so similar mood tones stay distinguishable.
- Tamagotchi-style actions: Feed / Play / Pat / Rest / Report, each multi-frame.
- Transparent always-on-top draggable overlay; click-through hit-testing.
- SQLite + FTS5 memory store, ranked by importance × recency × confidence.
- Daily "dream" reflection file.
- Optional Ollama chat with **hard cooldowns** to prevent spam and bills; graceful fallback when offline.
- Sandboxed file inbox (drop .txt/.md/.json; Mochi asks before reading).
- Local-first, no accounts, no cloud, no telemetry.

## Platform & distribution
- Cross-platform (Windows / macOS / Linux) via Tauri 2 + Svelte 5 + Rust + SQLite.
- GitHub, open source. MIT.

## Pricing
- Free (optional Ollama for chat).

## Where it sits in the landscape
The "simulation-first, AI-optional" entry. The most thoughtful critique of the AI-companion cluster from *within* the cluster. Their critique of "chatbots wearing a mascot" is exactly our critique.

## Takeaway for MeowBuddy
- **Their category critique is our category critique.** They solve it by making the LLM optional and the simulation primary. We solve it by removing the LLM entirely. Same diagnosis, more committed treatment.
- **Mood glyphs are a good idea to borrow** — readable state via small visual cues is exactly the "behavior vocabulary" pattern we want. **But their "♡ lonely" glyph is the trap** — it encodes neglect-guilt, which [synthesis.md](../../synthesis.md) §3 forbids. We can borrow the *pattern* (glyphs for mood) while restricting the *vocabulary* (no lonely / sad / hungry-needs-you states).
- 14 sprite states is a useful frame count benchmark for a "feels alive" pet. Our v1 has fewer (idle, purr, sleep, slow-blink) but each is higher-fidelity (32-bit, more frames). Our roadmap expands the *vocabulary*, not the count.
- Their 3-second tick is a good cadence reference for the simulation loop. Our behavior scheduler can run on a similar tick but act far less frequently — we're not simulating needs/decay, just picking the next comfort action.
- "Hard cooldowns to prevent spam and bills" is a great engineering honesty note — it admits the AI is a liability to the experience. We remove the liability by removing the AI.
- Cross-platform Tauri is a different stack bet than our native Swift. Their cross-platform reach is real; our native macOS polish + App Store reach is a different trade. Not directly comparable.
