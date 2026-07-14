---
name: ScreenPets
slug: screenpets
url: https://github.com/sealovesky/ScreenPets
group: nostalgic
platform: macOS
distribution: github
pricing: free
price_usd: null
art_style: pixel-8bit
audio: false
ai: false
permissions: []
notch_mode: false
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# ScreenPets

## Goal (in their words)
"A lightweight macOS menu bar application that brings back the nostalgic desktop pet experience. Watch cute animated pets roam across your screen while you work." Nostalgia revival, multi-monitor focused.

## Primary features
- Three pets: Dragon (Chinese dragon breathing flames), Nyan Cat (rainbow cat meme), Ghost (friendly floating ghost).
- Movement modes: secondary-screen-only, cross-screen, free-roam.
- Multi-monitor support: seamless movement across monitors, per-screen rendering window, coordinate transformation.
- Customization: adjustable pet size (0.5x–3x), always-on-top, easy toggle from menu bar.
- Settings: pet type, movement mode, size.

## Platform & distribution
- macOS 14.0 (Sonoma)+. SwiftUI + AppKit (NSWindow).
- GitHub releases. MIT.

## Pricing
- Free.

## Where it sits in the landscape
The "nostalgic roaming mascot" entry. Heritage callback to eSheep/Shimeji, focused on multi-monitor roaming. No warmth vocabulary; the pet just moves across screens.

## Takeaway for MeowBuddy
- **Their roadmap is a list of things MeowBuddy ships in v1.** Roadmap items: pet interactions (click reactions, idle animations), sound effects, mood/state system. Our v1 has the behavior vocabulary (idle, purr, sleep, slow-blink) and audio. They're announcing as future what we're building as present.
- Their tech stack (SwiftUI + AppKit NSWindow) is adjacent to our planned stack (AppKit + SpriteKit). Their approach uses SwiftUI Canvas/GraphicsContext for drawing; we'll use SpriteKit for the sprite-sheet animation. Both valid; SpriteKit is better for multi-frame sprite animation.
- Multi-monitor roaming is a feature we explicitly defer (v1 pins the cat near the menu bar). Their multi-monitor work is a useful reference if we ever add roaming — they solved coordinate transformation between screens, which is the hard part.
- "Always-on-top, above menu bar and dock" is the rendering layer we need too. Confirmed doable in SwiftUI/AppKit.
- The pet roster (Dragon, Nyan Cat, Ghost) is eclectic/novelty. Our single-cat focus is a different bet — depth of one creature vs variety of three. Nyan Cat specifically is a meme reference; we're aiming for warmth, not meme.
- CVDisplayLink at 60fps for the animation loop is their choice. We should consider dropping fps in idle/sleep states to hit the <1% CPU target — [synthesis.md](../../synthesis.md) implies this; 60fps constant is overkill for a sleeping cat.
