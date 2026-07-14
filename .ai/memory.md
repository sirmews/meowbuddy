# .ai/memory.md — MeowBuddy Decision Log

> Long-term knowledge about this project. Append new entries; do not delete history.
> Format: `## YYYY-MM-DD — Topic`
> This is the *why over time*; `docs/ARCHITECTURE.md` is the *current state*.

---

## 2026-07-14 — Tech stack locked

- **Language:** Swift 6 (Xcode 26.6, Swift 6.3.3 via xcrun).
- **UI shell:** AppKit (`NSStatusItem`, borderless always-on-top `NSWindow`).
- **Rendering:** SpriteKit (32-bit sprite-sheet animation).
- **Audio:** AVFoundation (purr playback, first-class).
- **State:** `@Observable` + `@State`; never `ObservableObject`/`@Published`.
- **Concurrency:** `SWIFT_STRICT_CONCURRENCY=targeted` for v1; `complete` later.
- **Logging:** `os.Logger` with subsystem/category; no `print()`.
- **Testing:** Swift Testing (`@Suite`/`@Test`/`#expect`), not XCTest.
- **Deployment target:** macOS 14 (Sonoma) — required for `@Observable`.

## 2026-07-14 — Project generation: XcodeGen

- `project.yml` is the source of truth; `.xcodeproj` is generated + gitignored.
- Eliminates `.pbxproj` merge conflicts and agent corruption.
- CI validates `project.yml` via `xcodegen generate` success (no `git diff` drift check — generated file is gitignored).

## 2026-07-14 — Module split: two targets for test isolation

- `MeowBuddyCore` (static library) + `MeowBuddy` (app executable).
- The split exists for **test isolation** (host-less logic tests via `@testable import MeowBuddyCore`), NOT for purity.
- **Correction from an earlier assumption:** Swift *system* frameworks (SpriteKit, AppKit, AVFoundation) are importable from any target — the compiler cannot enforce "no SpriteKit in Core" the way navi-code's TS compiler enforces package boundaries. A static library's symbols resolve through the app's links.
- Purity is enforced by ast-grep + a Core pre-build purity script, not the target split.

## 2026-07-14 — Enforcement layers

- **ast-grep** (the literal tool) is the primary architectural boundary enforcer — rules ban UI-framework imports in `Core/`, run in pre-commit + CI, no in-source disable.
- **Core pre-build purity script** (`scripts/check-core-purity.sh`, wired into `project.yml` preBuildScripts) mirrors ast-grep as a local-build gate — fails the Xcode build on every build.
- **SwiftLint** (realm, `--strict`) is a secondary readable linter for general quality (`print()` ban, force-unwrap, file-length). Disable-able in-source, so not the boundary gate.
- **SwiftFormat** (nicklockwood) owns style; auto-fixes on commit.
- **Type system** (Swift 6 `targeted` concurrency, `Sendable`) catches data races as compile errors.

## 2026-07-14 — Tooling pinned via Mint

- `Mintfile` pins `realm/SwiftLint@0.65.0` and `nicklockwood/SwiftFormat@0.62.1`.
- Local and CI use identical versions via `mint bootstrap` / `mint run`.
- ast-grep installed via Homebrew (0.44.0).

## 2026-07-14 — Agent skills repo-local + gitignored

- `swiftui-pro` and `swift-concurrency-pro` installed into `.claude/skills/` (per-project scope).
- Gitignored to avoid leaking environment-specific details.
- Reproducible via `make install-skills` (runs `npx skills add`).

## 2026-07-14 — Governance: AGENTS.md + memory.md

- `AGENTS.md` (canonical) — agent discipline rules, ported from navi-code's philosophy to Swift.
- `.ai/memory.md` (living) — this file; append-only dated decision log, lighter than ADRs (BrewUI style).
- PreToolUse guard for `*.pbxproj`/`*.entitlements`/`*.storyboard`/`*.xib` is advisory in non-Claude environments; the hard guard is the XcodeGen two-target design + ast-grep.

## 2026-07-14 — Public GitHub repo created

- Repo: `sirmews/meowbuddy` (public), SSH remote, `main` branch.
- Initial commit: docs only (architecture, documentation guide, research tree).
- `.gitignore` excludes `.xcodeproj`, `.claude/skills/`, `.claude/settings.json`, build outputs.

## 2026-07-14 — Roadmap doc created (`docs/ROADMAP.md`)

- Added `docs/ROADMAP.md` as a **living** doc to track v1 scope, phase status, and what's next.
- Motivation: `.ai/memory.md` is a decision log (why over time), plans are ephemeral, and `ARCHITECTURE.md` is current code state — nothing tracked project progress, risking drift.
- Scope truth comes from the product plan (`ae80a3b1`); the roadmap tracks progress against it, phase by phase.
- Wired into `docs/DOCUMENTATION.md`: file tree, living-docs section, and quick-reference table.
- Status convention: ✅ complete, 🚧 in progress, ⬜ not started, ⛔ blocked.
- Phase 0 (foundation & governance) marked complete; Phases 1–5 not started.
