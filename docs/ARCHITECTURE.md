---
canonical: true
title: "MeowBuddy — Architecture"
status: canonical
last_updated: 2026-07-14
plan_ref: 1fa6d2c8-4486-4380-81f1-6d171c614acd
product_plan_ref: ae80a3b1-d17d-4b17-a507-64d4102c9727
---

# MeowBuddy — Architecture

> **Canonical document.** Front matter `canonical: true` marks this as concrete and binding. Ephemeral notes, research, and competitor analysis live under `docs/research/` and are *not* canonical. When this document and another doc conflict, this one wins. Update `last_updated` on any change.

## 1. Purpose

MeowBuddy is a lightweight macOS menu-bar companion: an animated 32-bit-style cat that sits in the menu bar and randomly performs comforting actions (purr, sleep, slow blink) to make the user feel warmth and less alone. The architecture's job is to keep this small app from turning into slop under agentic development — boundaries enforced by the compiler, a linter, a formatter, and governance docs that keep the agent honest.

This document is the single source of truth for structure, boundaries, tooling, and conventions. It is informed by the product/build plan (`ae80a3b1`) and the tooling setup plan (`1fa6d2c8`).

## 2. Tech stack

| Concern | Choice | Rationale |
|---|---|---|
| Language | Swift 6 | Modern concurrency, App Store native, SpriteKit/AppKit purpose-built for the use case |
| UI shell | AppKit (`NSStatusItem`, borderless always-on-top `NSWindow`) | Menu-bar presence + transparent click-through sprite window |
| Rendering | SpriteKit | 32-bit sprite-sheet animation, performant, native |
| Audio | AVFoundation | Purr playback, first-class channel |
| State | `@Observable` + `@State` | Modern Observation; never `ObservableObject`/`@Published` |
| Concurrency | `SWIFT_STRICT_CONCURRENCY=targeted` (v1) | Strict enough to catch real races; `complete` later once the AppKit/timer surface stabilizes |
| Logging | `os.Logger` (subsystem/category) | Sandbox-safe, structured, no `print()` in shipping code |
| Testing | Swift Testing (`@Suite`/`@Test`/`#expect`) | Modern; not XCTest |
| Deployment target | macOS 14 (Sonoma) | Required for `@Observable`; App Store users skew recent. Explicit reach-vs-modernity tradeoff (see §9) |

## 3. Module boundaries (the agent-proof core)

**Two XcodeGen targets**, not a single target with folder boundaries. This is the single most important decision in this document and the outcome of an adversarial review of an earlier single-target proposal.

```
┌─────────────────────────────────────────────────────┐
│  MeowBuddy  (app executable)                        │
│  links: AppKit, SpriteKit, AVFoundation             │
│  ┌──────────────┐  ┌────────────┐  ┌──────────────┐  │
│  │  App/        │  │ Rendering/ │  │  Audio/      │  │
│  │  (menu bar,  │  │ (SpriteKit │  │  (purr,      │  │
│  │   windowing, │  │  scene,    │  │   DND-aware) │  │
│  │   lifecycle) │  │  sprites)  │  │              │  │
│  └──────┬───────┘  └─────┬──────┘  └──────┬───────┘  │
│         │                │                │          │
│         └────────────────┼────────────────┘          │
│                          ▼                            │
│  Shared/ (extensions, constants, Logger categories)   │
└──────────────────────────┬──────────────────────────┘
                           ▼
┌─────────────────────────────────────────────────────┐
│  MeowBuddyCore  (library target)                    │
│  links: NO UI frameworks (no AppKit/SpriteKit/AVF)   │
│  • cat behavior state machine                       │
│  • action scheduling                                 │
│  • action vocabulary (purr/sleep/slow-blink/...)     │
│  • pure, deterministic, fully testable in isolation │
└─────────────────────────────────────────────────────┘
```

**Why two targets — test isolation, not purity:** The two targets exist so `MeowBuddyCore` can be tested as fast host-less logic tests (`@testable import MeowBuddyCore` without launching the app). They do **not** enforce framework purity: Swift *system* frameworks (SpriteKit, AppKit, AVFoundation) ship in the macOS SDK and are importable from any target — `import SpriteKit` compiles in Core regardless of target linking, and a static library's symbols resolve through the app's links. So the compiler cannot enforce "no SpriteKit in Core" the way navi-code's TS compiler enforces package boundaries. Purity is enforced by ast-grep + a Core build-phase script (see §4), not by the target split.

**Dependency rule (one-way):** `MeowBuddy` → `MeowBuddyCore`. Core never imports the app. Core contains zero `AppKit`/`SpriteKit`/`AVFoundation` references. Core is tested via `@testable import MeowBuddyCore` with no UI mocking.

**Folder layout within the app target:** `App/`, `Rendering/`, `Audio/`, `Shared/`. These are organizational, not enforcement boundaries — enforcement is the target split.

## 4. Enforcement layers

Boundaries are enforced redundantly, strongest layer first:

| Layer | Tool | What it catches | Strength |
|---|---|---|---|
| **AST rules** | ast-grep (the "AST grep equivalent") | `import SpriteKit/AppKit/AVFoundation` in `Core/`; other architectural patterns | Hard gate — runs in pre-commit + CI; **not** disable-able in-source |
| **Build script** | Core pre-build purity script (in `project.yml`) | Forbidden UI-framework imports in `Core/` | Hard — fails the Xcode build on every local build; in-source undisable |
| **Type system** | Swift 6 `targeted` concurrency, `Sendable` | Data races, isolation violations | Hard — compile error |
| **Linter** | SwiftLint (realm), `--strict`, custom rules | `print()`, force-unwrap, file-length, general quality | Soft — in-editor, disable-able; CI blocks |
| **Formatter** | SwiftFormat (nicklockwood) | Style drift, import ordering | Soft — auto-fixed on commit |
| **Governance** | `AGENTS.md` + agent skills | Architectural slop decisions | Convention — read by the agent |

The compiler does **not** enforce framework-import boundaries for Swift system frameworks (they are in the macOS SDK and importable from any target). The real architectural gate is **ast-grep + the Core build-phase purity script** — both run in the pipeline and cannot be silenced with an in-source `// swiftlint:disable`. SwiftLint remains the readable, in-editor linter for general quality, but it is not the boundary enforcer.

## 5. Project generation

- **XcodeGen** — `project.yml` is the source of truth. The `.xcodeproj` is generated (`xcodegen generate`) and **gitignored**.
- This eliminates `.pbxproj` merge conflicts and agent corruption of the binary-ish project file. The agent cannot corrupt a `.pbxproj` that is regenerated from `project.yml` on every build.
- CI validates `project.yml` by running `xcodegen generate` successfully. There is no `git diff` drift check (the generated `.xcodeproj` is gitignored by design).

## 6. Tooling (version-pinned via Mint)

- **Mintfile** pins `nicklockwood/SwiftFormat` and `realm/SwiftLint` so local and CI use identical versions.
- `.swiftformat` — Swift version, 4-space indent, 120-char lines.
- `.swiftlint.yml` — `opt_in_rules` (`force_unwrapping`, `empty_count`, `file_length`, `type_body_length`, `function_body_length`), custom rules (framework import bans, `print()` ban, `try!` ban), `excluded` for `DerivedData`/`.build`.
- `.swift-version` — `6.0` for deterministic SwiftFormat behavior.
- **Pre-commit** — SwiftFormat auto-fix → SwiftLint `--strict --fix` → SwiftLint `--strict` on staged Swift files.
- **CI** — macOS runner: `mint bootstrap` → `xcodegen generate` → `swift build` → `swift test` → `mint run swiftlint --strict` → `mint run swiftformat --lint`.
- **Makefile** — single dev-loop entry point: `make bootstrap`, `make generate`, `make build`, `make test`, `make check`.

## 7. Governance

- **`AGENTS.md`** — agent discipline rules (ported from navi-code's `AGENT.md` to Swift): read context first, no blind regex replacements, no `try!`/force-unwrap, no `print()`, Core must stay pure, SpriteKit node construction only in `Rendering/`, audio only in `Audio/`, run `make check` before handoff, leave no placeholders. Includes the repo-local skills install command.
- **`.ai/memory.md`** — append-only dated decision log (BrewUI style), lighter than ADRs. New decisions are appended, never overwritten. This `ARCHITECTURE.md` is the canonical snapshot; `.ai/memory.md` is the history.
- **PreToolUse guard** — blocks agent edits to `*.pbxproj`, `*.entitlements`, `*.storyboard`, `*.xib`. Under XcodeGen the `.pbxproj` concern is largely moot (regenerated), but the guard remains a soft backup for entitlements/storyboards. In non-Claude environments this is advisory via `AGENTS.md` convention, not a hard block — the hard guard is the XcodeGen two-target design.
- **Repo-local agent skills** — `swiftui-pro` and `swift-concurrency-pro` installed into `.claude/skills/` (per-project scope), **gitignored** to avoid leaking environment-specific details. The exact `npx skills add` command is documented in `AGENTS.md` and `scripts/bootstrap` so a fresh clone reproduces the setup on demand.

## 8. Testing strategy

- **Core tests first** — `MeowBuddyCore`'s state machine transitions and action scheduling are the highest-value tests and require no UI mocking. This is where TDD pays off.
- **App-level tests via seams, not live AppKit** — macOS CI is brittle around headless `NSStatusItem`/`NSMenu` tests (per CodexBar's documented experience). Cover menu/window behavior through state/model seams (`MenuDescriptor`-style indirection), not by constructing live `NSStatusBar` flows unless the AppKit wiring itself is the thing under test.
- **No real audio/device access in tests** — stub the audio adapter; never trigger real `AVAudioSession` or system prompts in CI.

## 9. Explicit decisions and tradeoffs

These are silent defaults made explicit by the adversarial review. Each is a deliberate tradeoff, not an oversight.

- **macOS 14 deployment target** — cuts off Sonoma-and-below users. Chosen for `@Observable` (needs 14+); App Store users skew recent. Revisit only if market data shows meaningful pre-Sonoma demand.
- **`targeted` not `complete` concurrency** — `complete` is noisy with AppKit + timers + SpriteKit. `targeted` catches real races without slowing early dev. Promote to `complete` once the surface stabilizes.
- **Two targets for test isolation, not purity** — `MeowBuddyCore` as a static library enables fast host-less logic tests. Framework purity is enforced by ast-grep + a build-phase script, not the target split (Swift system frameworks are importable from any target). Revisit SPM only if the codebase crosses ~5k lines or gains a second app target.
- **XcodeGen over hand-maintained `.xcodeproj`** — adds a tool + `xcodegen generate` step, but eliminates `.pbxproj` merge conflicts and agent corruption. Worth it for an agentic workflow on a project the user doesn't hand-edit in Xcode often.
- **SwiftFormat over apple/swift-format** — more configurable (Biome-like), de-facto standard across shipped Swift 6 menu-bar apps in research. apple/swift-format is the official alternative.
- **Repo-local, gitignored agent skills** — env-isolation at the cost of a fresh clone needing `scripts/bootstrap`. Chosen to avoid leaking environment-specific details into version control.

## 10. Open items (not yet canonical)

These are acknowledged gaps, not decisions. They become canonical when resolved and moved into the body above.

- **App Sandbox + entitlements** — App Store distribution requires sandboxing. The always-on-top transparent sprite window, click-through, and audio playback need validation under sandbox. Entitlements story is a gap to close before App Store submission.
- **Sprite-sheet format spec** — the product plan calls for commissioning 32-bit art; the on-disk sprite-sheet format (atlas layout, frame timing, action→frames mapping) is not yet defined. Codogotchi's `AgentSprites` JSON+PNG format is a reference.
- **Audio implementation details** — off-by-default, respect DND/fullscreen/audio-device-changes (per risks.md R6). Concrete `AVAudioSession` handling not yet specified.

## 11. References

- Product/build plan: `ae80a3b1-d17d-4b17-a507-64d4102c9727`
- Tooling setup plan: `1fa6d2c8-4486-4380-81f1-6d171c614acd`
- Research tree: `docs/research/` (not canonical — strategy reference)
- Risks: `docs/research/risks.md` (R6 audio, R8 menu-bar/sprite-window tension)
- External precedents: navi-code enforcement stack, Apple SwiftUI Agent Skill, AgentPlaybook `swift-architecture.md`, NativeFirst SPM field notes, swiftui-tetris (decoupled Core), CodexBar/BrewUI/FrameStrip (shipped Swift 6 menu-bar apps).
