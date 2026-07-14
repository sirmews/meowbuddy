---
name: DeskCat
slug: deskcat
url: https://github.com/ppxinyue/DeskCat
group: ai-companion
platform: macOS
distribution: github
pricing: free
price_usd: null
art_style: pixel-8bit
audio: true
ai: true
permissions: [accessibility, screen-recording, calendar, reminders, location, microphone]
notch_mode: false
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# DeskCat

## Goal (in their words)
"A personal AI desktop companion for calm work, smarter focus, coding sessions, and your day-in-review Timeline." Four pillars: companion + AI chat + focus guard + smart timeline.

## Primary features
- Desktop companion: cat/dog/custom avatar, idle/work/rest/drinking/thinking/sleeping states; pet or orb mode; opacity/size/motion/always-on-top; voice output (cloud TTS + system fallback).
- AI chat: compact + full window; text/screenshots/images/PDF/DOCX; STT/TTS; OpenAI-compatible; built-in calls via Supabase Edge Functions (HMAC-signed).
- **Focus guard:** foreground app + window title + browser URL matching; distraction reminders; water/rest reminders; game/fullscreen detection; coding-mode for Codex + Claude Code (working/done/needs-input states).
- **Smart timeline:** foreground activity timeline; short-switch folding; idle pause; background markers; 14-day focus stats; top apps; distraction ranking; optional cloud sync via Supabase.
- System Knowledge Base: local time, weather, device info, Calendar, Reminders (when authorized).

## Platform & distribution
- macOS + Windows. Electron 39 + React 19 + Vite + Tailwind + Radix.
- GitHub releases (DMG for Apple Silicon + Intel; Windows installers unsigned).

## Pricing
- Free. Cloud sync optional; built-in AI proxy keeps server-side keys.

## Where it sits in the landscape
The maximalist productivity + AI + timeline direction. The opposite end of the scope spectrum from MeowBuddy. Every permission, every integration, every feature.

## Takeaway for MeowBuddy
- **The negative reference for scope and permissions.** DeskCat requests Accessibility, Automation/System Events, Calendar, Reminders, Location, Microphone, AND Screen Recording. This is the maximal privacy surface a "companion" can ask for. Our zero-permissions stance is the diametric opposite and a clean differentiator.
- The four-pillar structure (companion + chat + focus + timeline) is a productivity-suite architecture. We have one pillar (companion) and refuse the other three.
- Their "calm work, smarter focus" framing sounds warm but the execution is surveillance-flavored (timeline sampling, distraction ranking, coding-agent monitoring). The warmth is a veneer on a productivity tool. This is Trap 1 + Trap 2 combined.
- Their cloud sync via Supabase + Edge Functions is a maintenance and privacy liability we don't take on. Our app is fully local; no backend, no sync, no server bills.
- Useful only as a "what not to become" reference. A user who wants DeskCat is not our user, and vice versa.
