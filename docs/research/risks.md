---
title: MeowBuddy Risk Register
purpose: Structured risks to the differentiation strategy, with likelihood, impact, and mitigation.
last_updated: 2026-07-14
---

# MeowBuddy — Risk Register

Each risk: **description · likelihood · impact · mitigation · owner signal.** Likelihood and impact are low / medium / high. This is a living doc — revisit when a competitor ships something or when we hit an App Store review issue.

## R1 — CuteCompanion already owns our words on the App Store
**Likelihood: high (it's already true) · Impact: medium**
[CuteCompanion](competitors/nostalgic/cutecompanion.md) is live on the App Store with our exact positioning ("feel less empty," "comforting presence"). Their feature set is thin (swappable sprites + hide toggle), so they win on *language* but lose on *execution depth*.
- **Mitigation:** Do not try to out-position them on copy. Out-execute on the five differentiators in [synthesis.md](synthesis.md): audio/purr, the behavior vocabulary, no-guilt philosophy, 32-bit art. Our App Store listing should *show* the cat doing comfort things (video/screenshots of purr + slow blink + sleep), not just claim warmth in text. If a user searches "comfort pet mac," we want our screenshots to look more alive than theirs.
- **Signal to watch:** If CuteCompanion ships audio or a purr, the gap narrows. Monitor their App Store version history monthly.

## R2 — App Store review sensitivity to emotional/mental-health framing
**Likelihood: medium · Impact: high (can block submission or force re-wording)**
Apple can be cautious about apps implying mental-health claims. [Unimo](competitors/emotional/unimo.md) and [Emy](competitors/emotional/emmy-blueheart.md) both carry explicit "not therapy, not diagnosis" disclaimers — a signal that this framing attracts review scrutiny.
- **Mitigation:** All copy (App Store description, in-app, screenshots) stays in **comfort / company / warmth** territory. Banned words in our metadata: "anxiety," "depression," "mental health," "therapy," "treatment," "wellbeing" (borderline — avoid unless Apple clears it), "loneliness" (ironic given our mission, but it reads clinical). Allowed: "company," "warmth," "cozy," "a quiet friend," "keeps you company," "feels less alone" (soft, emotional, non-clinical). Write the privacy policy to state the app collects no data and makes no health claims. Pre-emptively prepare a review-appeal note: "This app is an entertainment/companion app. It does not diagnose, treat, or address any medical condition."
- **Signal to watch:** App Review rejections citing Guideline 1.4 (medical/health) or 5.0 (metadata). If hit, reword and resubmit; do not argue.

## R3 — Art quality determines whether $3.99 feels justified
**Likelihood: medium · Impact: high**
The 32-bit art differentiator (synthesis §4) only works if the art is genuinely warm and crafted. If the sprites look cheap or AI-generated, the positioning collapses and the price feels unjustified next to [Pixel Pet](competitors/productivity/pixel-pet.md) at $1.99.
- **Mitigation:** Budget real time/money for art. Spec the sprite-sheet format precisely (frame size, fps, action→frame mapping, palette constraints) so a commissioned artist can deliver consistently. Reject AI sprite generators for the core cat — they produce 8-bit or inconsistent frames. Validate the art by viewing it at actual menu-bar size (≈18–32px tall) before approving.
- **Signal to watch:** If we can't get the cat to look warm at 24px tall, we're not ready to ship.

## R4 — Scope creep toward productivity / AI features
**Likelihood: medium · Impact: high (would collapse the differentiation)**
The pressure to "add just a Pomodoro timer" or "add a little chat" will be constant — they're easy to build and obvious feature requests. Each one moves us toward Trap 1 or Trap 2 in [synthesis.md](synthesis.md).
- **Mitigation:** The [synthesis.md](synthesis.md) §"What this implies for the build" and the audit checks in §1 and §3 are the gate. Any feature that asks the user to do, remember, or return at a time fails the no-agenda test. Any feature that introduces sadness-on-absence fails the no-guilt test. Keep a public "What MeowBuddy will never do" section in the README/FAQ — making the commitments public makes them harder to walk back.
- **Signal to watch:** A roadmap item that includes the words "streak," "reminder," "score," "level," "chat," or "AI."

## R5 — Competitor copies the no-AI + audio combination
**Likelihood: low–medium · Impact: medium**
Nothing structural stops a competitor from dropping AI and adding purr audio. Our window is the time it takes them to notice us and react.
- **Mitigation:** Ship v1 with audio + the behavior vocabulary *together*, not just the sprite — that's the combination that's hard to copy in a sprint. Build the brand (name, art, tone) so that even a feature-copy still feels like a clone of us, not a peer. Move fast on v1.1+ with the roadmap actions (greet-on-return, watch-you) to stay a vocabulary ahead.
- **Signal to watch:** A competitor shipping a "purr" feature in their release notes.

## R6 — Audio implementation pitfalls on macOS
**Likelihood: medium · Impact: medium**
Purr audio sounds simple but has edge cases that, if mishandled, break the "quiet, low-CPU, unobtrusive" promise and can annoy users into uninstalling.
- **Mitigation:** Off by default; gentle opt-in on first launch. Must respect: Do Not Disturb / Focus modes, fullscreen apps (pause or duck), audio-output-device changes (don't crash if output switches to AirPods mid-purr), system volume (scale with system, never override). Low volume ceiling in settings. Loop seamlessly with no click/pop at the loop point. Probe the audio-session category so we don't interrupt music or calls. Test on a clean install with no other audio playing.
- **Signal to watch:** Reviews mentioning "annoying," "won't stop," or "interrupted my music."

## R7 — "Feel less alone" underdelivers if the cat is static
**Likelihood: medium · Impact: high**
If the cat only sits in the menu bar and rarely acts, the emotional job isn't done — it's just an icon. The warmth depends on the cat *doing comforting things at a believable cadence*.
- **Mitigation:** The behavior scheduler is a first-class component, not an afterthought. Tune action frequency so the cat feels alive without nagging (rough target: an observable action every 2–8 minutes, with long quiet stretches at night). The greet-on-return action (roadmap) is the highest-emotional-payoff-per-complexity item — prioritize it for v1.1 even though v1 ships purr+sleep+slow-blink.
- **Signal to watch:** User-test sessions where the user forgets the cat is running.

## R8 — Menu-bar-only vs sprite-window tension
**Likelihood: low · Impact: medium**
The plan locks "cat pinned near the menu bar" for v1. A tiny menu-bar icon may be too small to read emotion from, undercutting the vocabulary differentiator. A larger sprite window risks intrusiveness (Trap 3 boundary, toward Desktop Goose).
- **Mitigation:** Ship both surfaces in v1: a menu-bar icon (presence) + a small pinned sprite window near the menu bar edge (expression). Keep the sprite window click-through and modestly sized so it never blocks work. Test the sprite at 48–96px tall; below that the slow-blink isn't readable.
- **Signal to watch:** If users can't perceive the slow blink, the differentiator isn't shipping.

## R9 — Open-source cloning
**Likelihood: low · Impact: low**
[TinyRoommate](competitors/ai-companion/tiny-roommate.md) and [Pet Mochi](competitors/ai-companion/pet-mochi.md) are open source and forkable. Someone could fork toward our positioning.
- **Mitigation:** Open-source clones compete on a different axis (free, BYO-everything, dev-oriented) and don't reach the App Store paying audience. Our paid, polished, App Store-distributed, crafted-art route is a different market segment. Monitor but don't over-index.
- **Signal to watch:** A fork that drops AI and adds audio and ships a polished DMG.

## R10 — Over-reliance on a single emotional note
**Likelihood: low · Impact: medium**
"Pure warmth, nothing else" is a narrow pitch. If the warmth execution is one-note (only purring), users may tire of it within weeks.
- **Mitigation:** The behavior vocabulary (synthesis §2) is the hedge — varied actions at varied cadences keep the cat feeling like a *creature with moods* rather than a purring loop. Seasonal/occasional behaviors (the roadmap "bring a gift" action) add delight without agenda. Do NOT add streaks/progression to solve this — that's Trap 1.
- **Signal to watch:** DAU/MAU ratio dropping after the first month.
