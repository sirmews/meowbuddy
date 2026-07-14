---
name: Dockling
slug: dockling
url: https://dockling.space/
group: productivity
platform: macOS
distribution: dmg
pricing: paid
price_usd: 2.99
art_style: pixel-8bit
audio: false
ai: false
permissions: []
notch_mode: true
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# Dockling

## Goal (in their words)
The modern, native Shimeji replacement. "Less chaos, not more." Framed explicitly against the legacy Java Shimeji install pain.

## Primary features
- Native macOS app, signed and notarized, distributed as a normal DMG (drag to Applications, done).
- Lives in the dock, menu bar, or (on 14"/16" MacBook Pro) the notch.
- **Photo-to-pet**: upload a photo, a server generates a 9-frame pixel pet that looks like your dog/cat/partner.
- Walk/idle/sleep animations tied to a built-in Pomodoro timer.
- "Most requests from beta users were for less chaos, not more" — they deliberately dropped Shimeji's window-climbing/multiplication.

## Platform & distribution
- macOS, $2.99 one-time DMG. Signed and notarized (no Gatekeeper dance).

## Pricing
- $2.99 one-time.

## Where it sits in the landscape
The "native Shimeji replacement with personalization" play. Personalization (your pet from your photo) is the wedge; the Pomodoro is secondary.

## Takeaway for MeowBuddy
- The personalization wedge (photo → your pet) is genuinely popular and **not our fight**. We optimize for crafted warmth (one beautifully drawn 32-bit cat); they optimize for "it looks like *your* dog." Different value props. See [synthesis.md](../../synthesis.md) §4.
- Their "less chaos, not more" philosophy overlaps with our no-agenda stance — but they still ship a Pomodoro. The anti-chaos framing is cluster-wide now; we should go further and be explicitly anti-**obligation** (no timer, no streaks), not just anti-chaos.
- Their signed-and-notarized DMG route is the **distribution model we're explicitly NOT taking** (we're App Store). Their existence proves the DMG route works for this niche; our App Store choice is about reach and friction-free install, not a critique of theirs.
- Notch mode again — like Mac Pet, Dockling validates notch as a popular placement. We're holding notch for a later version to avoid me-too read against these two.
- 9-frame sprite generation is an interesting baseline for "how many frames does a pet need to feel alive." Our 32-bit behavior vocabulary needs more frames per action (purr loop, sleep breathing, slow blink) — budget for that in the sprite spec.
