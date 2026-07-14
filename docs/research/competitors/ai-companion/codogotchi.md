---
name: Codogotchi / AgentSprites
slug: codogotchi
url: https://codogotchi.app/
group: ai-companion
platform: macOS
distribution: web
pricing: free
price_usd: null
art_style: pixel-8bit
audio: false
ai: true
permissions: []
notch_mode: false
relevance: reference
closest_competitor: false
last_verified: 2026-07-14
---

# Codogotchi / AgentSprites

## Goal (in their words)
Codogotchi: "A macOS menubar pet for AI coding agents. It animates in response to agent lifecycle states such as thinking, reading, implementing, testing, errored, waiting, and delivery gates." AgentSprites: "Desktop pets that show you what Claude Code is doing."

## Primary features (Codogotchi)
- Small animated pet in the macOS menubar.
- Reacts to Codex, Claude Code, Cursor, Copilot for VS Code, and Antigravity.
- Default pet "Maew"; supports AI-generated, community-shared, and hand-drawn pets.
- Tiered spritesheets for Codex, Lite-Basic, Lite-Enhanced, and Son-of-Anton delivery-gate animation states.
- Install local agent hooks on first launch.

## Primary features (AgentSprites)
- Sprites walk along the screen and change behavior based on Claude Code state (working, waiting for input, requesting permissions, finished).
- One sprite per Claude Code session; multiple sessions get multiple sprites.
- Custom character packs (JSON + PNG spritesheets); hue rotation or character rotation to differentiate sessions.
- Hook-based event ingestion (CLI bundled in app).

## Platform & distribution
- macOS menubar. Codogotchi has a site + GitHub (cesarnml/codogotchi). AgentSprites is GitHub (hugodelahousse/agent-sprites), Swift 6.
- Free.

## Where it sits in the landscape
The developer-tool niche: pets as status indicators for AI coding agents. Not a companion product; a dev-feedback tool with a pet skin.

## Takeaway for MeowBuddy
- Different market entirely — these are for developers running multiple AI coding agents who want a glanceable status display. The "pet" framing is a playful skin on a monitoring tool.
- Confirms the "sprites reacting to state" pattern is popular, but here the state is *agent lifecycle*, not user emotion. Our cat reacts to its own comfort vocabulary, not to an external system's state.
- Their multi-session sprite-per-agent model is a clever dev-tool pattern but irrelevant to our single-cat, single-user companion model.
- AgentSprites' JSON + PNG character pack format (with `character.json` describing frameSize, scale, fps, animations, states) is a **useful reference for our sprite-sheet spec** — the structure (frame dimensions, fps per animation, state→animation mapping) is exactly what we need to spec for the commissioned 32-bit artist. Borrow the format, not the use case.
- Boundary case: the furthest point from us in the AI-companion cluster — pets as dev instrumentation, not companionship.
