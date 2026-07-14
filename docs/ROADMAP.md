---
canonical: false
status: living-document
title: "MeowBuddy — Roadmap"
last_updated: 2026-07-14
---

# MeowBuddy — Roadmap

> **Living document.** Tracks v1 scope, what's done, and what's next. Not binding — it reports status, it does not dictate architecture. When a milestone completes, update its status here. Source of scope truth: the product plan (`ae80a3b1`).

## v1 goal

Ship a lightweight macOS menu-bar cat that randomly performs comforting actions (purr, sleep, slow blink). One-time paid (~$3.99) on the App Store. No accounts, no network, no tracking. Success = the user feels warmth and less alone.

## Phases

### Phase 0 — Foundation & governance — ✅ Complete

The enforcement and tooling layer that keeps the app from drifting under agentic development. No product functionality; compiling stubs only.

- ✅ Two-target XcodeGen project (`MeowBuddyCore` lib + `MeowBuddy` app), macOS 14, Swift 6, `targeted` concurrency
- ✅ Core purity enforcement: ast-grep (pre-commit + CI, no in-source disable) + Core pre-build purity script
- ✅ SwiftLint (strict) + SwiftFormat, version-pinned via Mint
- ✅ Makefile (`generate`, `build`, `test`, `check`), pre-commit hook, CI workflow
- ✅ Governance: `AGENTS.md`, `docs/ARCHITECTURE.md`, `docs/DOCUMENTATION.md`, `.ai/memory.md`
- ✅ Repo-local agent skills (`swiftui-pro`, `swift-concurrency-pro`), gitignored
- ✅ Public repo: github.com/sirmews/meowbuddy

### Phase 1 — Visible animated cat — 🚧 Not started

Get a real cat on screen, animated, driven by the scheduler. This is the riskiest unknown (SpriteKit in a borderless click-through window) and the core of the product.

- ⬜ Sprite assets: 32-bit cat sprite sheets (idle, purr, sleep, slow-blink frames) + .icns app icon set (16–1024px, @2x)
- ⬜ Sprite-sheet loader + animation engine (SKActions / texture atlas) in `Rendering/`
- ⬜ Action → frame mapping (purr/sleep/slowBlink → animation sequences)
- ⬜ Borderless, transparent, always-on-top, click-through `NSWindow` near the menu bar
- ⬜ Wire `CatScheduler` → `CatScene` (scheduler picks action, scene plays the matching animation)
- ⬜ Idle/sleep low-fps states for <1% CPU
- ⬜ Scheduler: action duration + state lifecycle (currently only picks an action; needs timing, transitions, idle↔active)

### Phase 2 — Audio + menu bar — ⬜ Not started

Make it audible and controllable from the menu bar.

- ⬜ Bundled purr audio asset; `PurrPlayer` loops at low volume on `.purr`
- ⬜ DND / fullscreen awareness for audio (risks.md R6)
- ⬜ `NSStatusItem` menu: toggle cat visibility, settings, quit
- ⬜ Status item icon (replace `cat.fill` SF Symbol placeholder with app icon)

### Phase 3 — Settings + launch-at-login — ⬜ Not started

User-facing configuration and persistence.

- ⬜ SwiftUI settings popover: toggle actions on/off, volume, cat size
- ⬜ `@AppStorage` / UserDefaults persistence for settings
- ⬜ Launch-at-login via `SMAppService.mainApp.register()` (no helper bundle)

### Phase 4 — App Store packaging — ⬜ Not started

Bundle, sign, and prepare for submission.

- ⬜ App Sandbox entitlements (no network/file entitlements; fully local)
- ⬜ Signed `.app` bundle, Info.plist polish (LSUIElement, LSMinimumSystemVersion)
- ⬜ App Store Connect metadata, 5 screenshots, privacy policy page
- ⬜ App icon .icns set in asset catalog

### Phase 5 — Submission — ⬜ Not started

- ⬜ App Store submission + first review pass
- ⬜ Address review feedback

## Scope discipline (v1 will NOT include)

Roaming across the full screen, multi-monitor, multiple pets, AI chat, Pomodoro, streaks, accounts, cloud, in-app purchase, notifications. Roadmap actions beyond purr/sleep/slow-blink (greet-on-return, watch-you, knead, bring-a-gift, empathy-purr) are post-v1.

## Status legend

- ✅ Complete — done and verified
- 🚧 In progress — actively being worked
- ⬜ Not started — on deck, not begun
- ⛔ Blocked — needs a decision or dependency
