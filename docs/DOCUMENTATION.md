---
canonical: true
title: "MeowBuddy — Documentation Guide"
status: canonical
last_updated: 2026-07-14
---

# MeowBuddy — Documentation Guide

> **Canonical document.** This defines how MeowBuddy's documentation is organized, what front matter means, and where every kind of document lives. When a question arises about "where does this doc go?" or "is this binding?", this file answers it.

## 1. Information architecture

MeowBuddy documentation separates into three tiers by authority: **canonical** (binding), **living** (maintained but not binding), and **ephemeral** (working notes). The tier is declared in front matter, not inferred from location.

```
meowbuddy/
├── docs/
│   ├── ARCHITECTURE.md          # canonical — structure, boundaries, tooling
│   ├── DOCUMENTATION.md         # canonical — this file; the doc system itself
│   ├── ROADMAP.md               # living — v1 scope, status, what's next
│   └── research/                # living — strategy reference, NOT binding
│       ├── README.md            # living — index + YAML schema for competitor files
│       ├── synthesis.md         # living — gap analysis, differentiators
│       ├── risks.md             # living — risk register
│       ├── pricing-context.md   # living — pricing landscape
│       └── competitors/         # living — one file per competitor, YAML front matter
│           ├── productivity/
│           ├── ai-companion/
│           ├── nostalgic/
│           └── emotional/
├── AGENTS.md                    # canonical — agent discipline rules (repo root)
├── .ai/memory.md                # living — append-only dated decision log
└── (plans)                      # ephemeral — managed via create_plan/edit_plans tools, not committed as files
```

### Tier definitions

| Tier | Front matter `status` | What it means | Examples |
|---|---|---|---|
| **Canonical** | `canonical` | Binding source of truth. When this conflicts with another doc, this wins. Changed deliberately, with `last_updated` bumped. | `ARCHITECTURE.md`, `DOCUMENTATION.md`, `AGENTS.md` |
| **Living** | `living-document` | Maintained and current, but not binding. Strategy reference, history, indexes. | `docs/research/*`, `.ai/memory.md` |
| **Ephemeral** | (none / `ephemeral`) | Working notes, scratch, superseded drafts. May drift or be deleted. | plans (tool-managed), scratch files |

A document's tier is **declared in front matter**, not assumed from its path. But path conventions (below) keep things findable.

## 2. Front matter

Every Markdown document under `docs/` starts with a YAML front matter block delimited by `---`. The front matter is what makes a document machine-greppable and self-describing — a reader (human or agent) can scan front matter across the tree without opening bodies.

### Required fields (all docs)

```yaml
---
canonical: true|false          # true only for canonical-tier docs
status: canonical|living-document|ephemeral
title: "MeowBuddy — <Subject>"
last_updated: YYYY-MM-DD
---
```

- `canonical` — boolean. `true` marks the document as binding. There should be very few of these.
- `status` — the tier name. Must agree with `canonical` (`canonical: true` ↔ `status: canonical`).
- `title` — human-readable, prefixed with `MeowBuddy —`.
- `last_updated` — ISO date. Bump on any substantive change. This is how we detect stale docs.

### Optional fields

- `purpose` — one-sentence description of why the doc exists (used in `docs/research/README.md`).
- `maintainer` — who owns keeping it current.
- `plan_ref` / `product_plan_ref` — ID of a plan document this doc relates to (for traceability).
- Domain-specific fields — the competitor files under `docs/research/competitors/` carry their own schema (see `docs/research/README.md`): `name`, `slug`, `url`, `group`, `platform`, `distribution`, `pricing`, `price_usd`, `art_style`, `audio`, `ai`, `permissions`, `notch_mode`, `relevance`, `closest_competitor`, `last_verified`.

### The `canonical` flag is the contract

`canonical: true` is the single field that separates "this is concrete and binding" from "this is just context." It exists because research, strategy, and competitor notes are valuable but must never be mistaken for decisions. If a doc does not have `canonical: true`, it is reference material — useful, but it does not override a canonical doc.

## 3. Where documents live

### Canonical docs — `docs/` root and repo root

- `docs/ARCHITECTURE.md` — structure, module boundaries, tooling, enforcement layers.
- `docs/DOCUMENTATION.md` — this file.
- `AGENTS.md` (repo root) — agent discipline rules. Lives at root so agents find it by convention.

Canonical docs are few and stable. Adding a new canonical doc is a deliberate act — ask whether it truly needs to be binding, or whether it belongs as a living doc.

### Living docs — `docs/research/`, `docs/ROADMAP.md`, and `.ai/`

- `docs/research/` — the strategy reference tree. Indexed by `docs/research/README.md`. Competitor files carry the competitor YAML schema. This entire subtree is `status: living-document`.
- `docs/ROADMAP.md` — the v1 roadmap: scope, phase status, what's done and what's next. Updated as milestones complete. Source of scope truth is the product plan; the roadmap tracks progress against it.
- `.ai/memory.md` — append-only dated decision log (BrewUI style). New entries are appended with a `## YYYY-MM-DD — Topic` header; history is never deleted. This captures the *why over time*; `ARCHITECTURE.md` captures the *current state*.

### Ephemeral docs — tool-managed, not committed

- **Plans** are managed via the `create_plan` / `edit_plans` tools, not as committed files. They are working artifacts for execution, not part of the durable doc set. A plan may inform a canonical doc (and is referenced by `plan_ref`), but the plan itself is ephemeral.
- Scratch notes, drafts, and superseded files are ephemeral and may live in a scratch area or be deleted.

### Where things do NOT go

- Do not put canonical docs under `docs/research/` — that subtree is living by convention.
- Do not commit generated artifacts (`.xcodeproj`, `.claude/skills/`, build outputs) — these are gitignored.
- Do not put agent-environment config (`.claude/settings.json`) in git — it is env-specific and gitignored.

## 4. Conflict resolution

When two documents disagree, authority flows top-down:

1. **Canonical docs** (`canonical: true`) win over everything.
2. Among canonical docs, the more specific one wins for its scope (e.g. `ARCHITECTURE.md` for structure, `AGENTS.md` for agent behavior).
3. **Living docs** inform but never override canonical.
4. **Ephemeral** docs (plans, scratch) have no authority over committed docs.

If a living doc reveals a decision that should be binding, promote it: write the decision into the relevant canonical doc, bump its `last_updated`, and record the change in `.ai/memory.md`.

## 5. Maintenance rules

- **Bump `last_updated`** on any substantive edit to a canonical or living doc.
- **Bump `last_verified`** on competitor files when re-checking a source.
- **Append, don't overwrite** in `.ai/memory.md` — it is a history.
- **Update the index** (`docs/research/README.md`) when adding or removing research files.
- **Keep front matter valid** — a doc with malformed front matter is ungreppable and effectively lost.
- **One canonical doc per concern** — don't fork the truth across two canonical files; merge or reference.

## 6. Quick reference

| You want to... | Put it in... | Tier |
|---|---|---|
| Define a binding architectural decision | `docs/ARCHITECTURE.md` | canonical |
| Explain the doc system itself | `docs/DOCUMENTATION.md` (this file) | canonical |
| Set agent behavior rules | `AGENTS.md` | canonical |
| Record why a decision was made, over time | `.ai/memory.md` | living |
| Capture competitor research | `docs/research/competitors/<group>/<slug>.md` | living |
| Analyze the market gap | `docs/research/synthesis.md` | living |
| Track risks | `docs/research/risks.md` | living |
| Track v1 progress | `docs/ROADMAP.md` | living |
| Justify pricing | `docs/research/pricing-context.md` | living |
| Plan a unit of work | a plan (via `create_plan` tool) | ephemeral |
| Scratch an idea | scratch / draft | ephemeral |
