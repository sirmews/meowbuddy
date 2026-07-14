---
name: Shimeji (Shimeji-ee / eSheep / Cathodemon)
slug: shimeji
url: https://github.com/kilkakon/Shimeji-ee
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
relevance: reference
closest_competitor: false
last_verified: 2026-07-14
---

# Shimeji (Shimeji-ee / eSheep / Cathodemon)

## Goal (in their words)
Japanese desktop mascot program (Shimeji, 2009, Group Finity). A pixel character that climbs your windows, falls off the edge, and multiplies into a small army. Shimeji-ee is the community cross-platform fork.

## Primary features (Shimeji-ee)
- Pixel mascot that walks, climbs open windows, falls when it runs out of surface, drags windows.
- Multiplication: one Shimeji can spawn dozens.
- Open sprite format: anyone can draw a 40-frame sprite sheet and replace the character (thousands of community packs exist).
- Window awareness: reads bounds of open windows as platforms.
- XML behavior tree.

## Primary features (eSheep)
- 90s Windows sheep on the taskbar; walks and sleeps. macOS port is incomplete (no window climbing). Single binary, minimal setup.

## Primary features (Cathodemon)
- Chunky retro creature that sits in your dock and yawns. No Pomodoro, no window awareness, no behavior trees. "Just a small character that exists." Free, native, 30-second install.

## Platform & distribution
- Shimeji-ee: cross-platform Java (.jar). macOS Big Sur–Sequoia, Intel + Apple Silicon, requires Java 17+.
- eSheep: macOS port, community.
- Cathodemon: native macOS, free.

## Pricing
- All free.

## Where it sits in the landscape
The heritage reference points. The original desktop-mascot lineage. Shimeji especially is "internet folklore that refuses to die" — beloved but installation-painful on modern macOS.

## Takeaway for MeowBuddy
- **Install friction is the legacy pets' fatal flaw.** Shimeji-ee requires installing Java, a Terminal command, and a Gatekeeper override. Most users give up at the Java step. This is exactly the pain native macOS + App Store distribution solves. Our entire distribution model (App Store, drag-to-Applications, no Terminal) is the modern answer to Shimeji's install hell.
- Shimeji's open sprite format (40-frame sheet, XML behavior tree) is the heritage model for community sprite packs. We're deliberately NOT doing custom/user sprites in v1 — we ship one crafted 32-bit cat. Community packs are a Trap 3-adjacent feature (breadth over depth) we defer.
- Window-climbing and multiplication are the Shimeji signatures — and they're the chaos behaviors [Dockling](../productivity/dockling.md) explicitly dropped ("less chaos, not more"). We're on the same side: no window-climbing, no multiplication, no dragging windows.
- Cathodemon's "just a small character that exists … no behavior trees" is philosophically closest to us among the heritage entries — but it's a 30-second-install dock yawn with no vocabulary. We're Cathodemon's spirit + a real comfort vocabulary + audio + 32-bit art.
- The Shimeji-ee 40-frame sprite sheet is a useful heritage benchmark for "how many frames does a richly-behaved mascot need." Our 32-bit vocabulary needs comparable frame counts per action (purr loop, sleep breathing, slow blink) — budget for ~30–40 frames total across the v1 vocabulary, not per action.
