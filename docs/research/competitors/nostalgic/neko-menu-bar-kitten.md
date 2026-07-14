---
name: Neko (menu-bar kitten)
slug: neko-menu-bar-kitten
url: https://ctey.dev/docs/projects/neko
group: nostalgic
platform: macOS
distribution: web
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

# Neko (menu-bar kitten)

## Goal (in their words)
"A tiny macOS menu bar app featuring a pixel sprite kitten that follows your mouse cursor across the screen." A revival of the classic Neko (the original Macintosh desktop cat).

## Primary features
- Animated pixel sprite kitten that tracks the cursor with smooth movement.
- Always-on-top window, including over fullscreen apps.
- Menu bar only — no Dock icon.
- Three size presets: Small (16px), Medium (24px), Large (32px).
- Three speed settings: Slow, Normal, Fast.
- Global shortcut Cmd+Opt+P to pause/resume.
- Settings persist between launches.

## Platform & distribution
- macOS. Swift + SwiftUI + Xcode.
- Documented on a personal site; download link.

## Pricing
- Free (personal project).

## Technical detail (from the author's writeup)
- Timer-driven animation loop at 0.16-second intervals (~6fps effective).
- State machine: idle / walking / running / scratching based on position relative to cursor.
- Sprite sheet: 5 columns × 6 rows of frames at base 16×16px, scaled up with nearest-neighbor to keep pixel art crisp.

## Where it sits in the landscape
The pure nostalgia revival — the classic Neko (cursor-following cat) rebuilt natively for modern macOS. Single behavior (chase cursor), no warmth vocabulary.

## Takeaway for MeowBuddy
- **The Neko lineage is alive and loved, but nobody has evolved it past "follow cursor."** This is the cleanest example of Trap 3 in [synthesis.md](../../synthesis.md): a beloved behavior (cursor-follow) frozen in amber, with no evolution toward comfort. Our behavior vocabulary is the evolution Neko never got.
- The sprite-sheet spec (5×6 grid, 16×16 base, nearest-neighbor scaling) is a useful minimal reference. Our 32-bit cat needs a richer sheet (more frames per action, larger base frames for 32-bit detail) but the grid + nearest-neighbor-scaling approach is the right pattern.
- 0.16s timer (~6fps) is a deliberately low frame rate to keep CPU down. We should be similarly disciplined — our [risks.md](../../risks.md) R6 and [synthesis.md](../../synthesis.md) §"What this implies for the build" both call for low CPU. 6fps is too low for a smooth slow-blink; 8–12fps is the likely sweet spot for our vocabulary.
- "Always-on-top including over fullscreen apps" is a useful confirmation that the window level we need is achievable in SwiftUI/AppKit.
- The state machine (idle/walking/running/scratching) maps cleanly to our planned FSM (idle/purr/sleep/slow-blink). The pattern is proven; we just swap the states for comfort vocabulary.
- Cmd+Opt+P global pause shortcut is a nice touch. We should consider a global "rest" toggle as a courtesy, though our cat already self-regulates cadence.
