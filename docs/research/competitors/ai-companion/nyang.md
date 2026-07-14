---
name: Nyang
slug: nyang
url: https://github.com/ghostiee-11/nyang
group: ai-companion
platform: macOS
distribution: github
pricing: free-byo-key
price_usd: null
art_style: pixel-8bit
audio: false
ai: true
permissions: [accessibility, input-monitoring]
notch_mode: false
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# Nyang

## Goal (in their words)
"A cozy pixel cat that lives on your Mac … floats over your windows, wanders, naps, follows your cursor, reacts to your typing, cheers you on while you code, and chats with you." Comfort-coded framing, AI-heavy execution.

## Primary features
- SpriteKit pixel cat floating over windows; borderless transparent always-on-top click-through overlay (AppKit window).
- Moods + eye-follow (pupils track cursor).
- Keyboard "kneading" + "overheat" reaction (reddens with steam when you type fast) — requires Accessibility + Input Monitoring.
- AI chat via Groq / Claude / Gemini (provider-agnostic), with personality; graceful fallback to a "sleepy message" when no key.
- Pomodoro focus buddy + reminders (incl. "remind me in 10 min").
- Pinned notes.
- Day/night moods; coat colors; cat sizes; launch at login.
- Onboarding asks for your name; guides through the two macOS permissions.

## Platform & distribution
- macOS 14+, Swift 6 + SpriteKit + AppKit. SwiftPM.
- GitHub release (not notarized). Install requires right-click → Open to bypass Gatekeeper.

## Pricing
- Free. BYO AI key (Groq free / Claude / Gemini). Keys stored locally.

## Where it sits in the landscape
The closest **technical blueprint** to what MeowBuddy would build: Swift + SpriteKit + AppKit transparent overlay + menu-bar shell. But the product is AI-heavy and productivity-laden — it's the AI-companion cluster's most polished macOS native entry.

## Takeaway for MeowBuddy
- **Technical precedent we can learn from.** The Swift + SpriteKit + transparent borderless click-through NSWindow + menu-bar shell architecture is proven here. We're building the same shell; the difference is what we put inside it (a behavior vocabulary, no AI, no chat, no permissions).
- Their roadmap lists "Sounds (meow / purr)" as **not yet shipped** — direct evidence the audio cell is empty even in the most polished AI cluster entry. See [synthesis.md](../../synthesis.md) §5.
- They require **Accessibility + Input Monitoring** for the typing reactions. We require **zero permissions**. This is a moat: their install has a permissions friction step; ours doesn't.
- The "kneading / overheat" typing reaction is a clever comfort-adjacent behavior, but it's reactive (to your typing) and requires invasive permissions. Our slow-blink and sleep are proactive and permission-free — same emotional job, no privacy cost.
- Their AI-chat-with-personality is the thing we explicitly do NOT do. The "graceful fallback to a sleepy message" when no key is set is a tacit admission that the AI is optional to the coziness — which argues for dropping it entirely, which is exactly our bet.
