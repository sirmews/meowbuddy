---
canonical: true
title: "MeowBuddy — Agent Guidelines"
status: canonical
last_updated: 2026-07-14
---

# MeowBuddy — Agent Guidelines

> **Canonical document.** Read this at the start of every session. These rules keep MeowBuddy from turning into slop under agentic development. They are binding; see `docs/DOCUMENTATION.md` for the tier system.

## 1. Read context first

- **Read `docs/ARCHITECTURE.md` before writing or proposing any code.** It defines the module boundaries, enforcement layers, and locked decisions.
- **Read `docs/DOCUMENTATION.md`** to understand where things go and what is canonical vs. living.
- **Read `docs/research/risks.md`** before touching audio, menu-bar, or App Store framing — it lists the traps.
- Do not assume. Search the codebase and read the relevant files before proposing changes.

## 2. Core purity (the agent-proof boundary)

- **`Core/` must never import `AppKit`, `SpriteKit`, `AVFoundation`, `UIKit`, `SwiftUI`, `WebKit`, `ScreenCaptureKit`, `CoreGraphics`, or `CoreAnimation`.**
- This is enforced by **ast-grep** (pre-commit + CI, not disable-able in-source) **and** the Core pre-build purity script in `project.yml` (fails the Xcode build). SwiftLint is a third backstop.
- The two-target split (`MeowBuddyCore` + `MeowBuddy`) exists for **test isolation**, not purity — Swift system frameworks are importable from any target, so the compiler alone cannot enforce this. The ast-grep rule is the real gate.
- If you find yourself wanting to import a UI framework in Core, you are in the wrong layer. Move the code to `Rendering/`, `Audio/`, or `App/`.

## 3. Code discipline

- **No `try!` or force-unwrapping.** Handle optionals explicitly. Use `guard let` / `if let` / `??`.
- **No `print()` in shipping code.** Use `AppLogger` (`Shared/AppLogger.swift`) — one `os.Logger` per category.
- **No blind regex find-and-replace** across the codebase to fix compiler errors. Edit files surgically; read the compiler output.
- **Leave no placeholders or TODOs that block compilation.** A `// TODO:` comment is fine; a stub that doesn't compile is not.
- **Run `make check` before declaring a task complete.** Format + lint + ast-grep must pass.
- **Run `make test` after Core changes.** The host-less Core tests are fast — use them.

## 4. Architecture rules

- **SpriteKit node construction lives only in `Rendering/`.** Never construct `SKNode`/`SKScene` in `App/` or `Core/`.
- **Audio playback lives only in `Audio/`.** Never use `AVAudioPlayer`/`AVAudioSession` outside `Audio/`.
- **State is `@Observable` + `@State`.** Never `ObservableObject`/`@Published` (we target macOS 14+).
- **Concurrency is `targeted` strict.** Mark `@MainActor` for UI state; keep heavy work off the main actor. `Sendable` for cross-actor data.
- **`project.yml` is the source of truth.** Never hand-edit the `.xcodeproj` (it is generated + gitignored). Edit `project.yml` and run `make generate`.
- **Do not edit `*.entitlements`, `*.storyboard`, `*.xib`** without explicit user instruction. These are guarded.

## 5. Git & workflow

- **Commit every logical sub-task.** Stage and commit before moving to the next phase.
- **Never run `git clean -fd` or `git reset --hard`.** Resolve conflicts file-by-file.
- **Never commit generated artifacts** (`.xcodeproj`, `.agents/`, build outputs) — they are gitignored.
- **Never commit agent environment config** (`.claude/settings.json`) — it is env-specific and gitignored.

## 6. Repo-local agent skills

Agent skills (`swiftui-pro`, `swift-concurrency-pro`) are installed **repo-local** into `.agents/skills/` and **gitignored** (env-specific). To set them up on a fresh clone:

```bash
make install-skills
```

This runs `npx skills add` for each skill. The skills are not committed; the command is the reproducible setup path.

## 7. Dev loop

```bash
make bootstrap   # once: install hooks + pinned tooling
make generate    # regenerate .xcodeproj from project.yml
make build       # build the app
make test        # run host-less Core tests
make check       # format + lint + ast-grep (run before handoff)
```
