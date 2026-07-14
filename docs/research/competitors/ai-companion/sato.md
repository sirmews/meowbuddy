---
name: Sato
slug: sato
url: https://github.com/vitalune/sato
group: ai-companion
platform: macOS
distribution: github
pricing: free-byo-key
price_usd: null
art_style: pixel-8bit
audio: false
ai: true
permissions: [accessibility, screen-recording, screen-content]
notch_mode: false
relevance: direct
closest_competitor: false
last_verified: 2026-07-14
---

# Sato

## Goal (in their words)
"An AI desktop companion with a pixel art pet … Select a region of your screen, type a question, and get a response in a speech bubble." Screenshot + question workflow.

## Primary features
- Screenshot a screen region, ask anything, get a streaming Claude response in a speech bubble.
- Chat sidebar for follow-up conversations with full context from the original screenshot.
- Five customizable sprites: Max (Samoyed), Sky (cat), Lexi, Rover, Paris.
- Context profiles: named profiles with plain-English instructions to customize behavior per task.
- Stealth mode: hide the sprite but keep the AI assistant accessible via hotkey.
- Direct API: your Anthropic API key, stored in Keychain. No proxy, no middleman.
- Fork of Clicky (by Farza Majeed), which laid the menu-bar + overlay + AI pipeline foundation.

## Platform & distribution
- macOS 14.2+. Swift (Xcode project, `leanring-buddy.xcodeproj` — legacy directory name).
- GitHub releases (.dmg). Requires Anthropic API key.

## Pricing
- Free. BYO Anthropic API key.

## Where it sits in the landscape
The "screen-reading AI assistant with a pet face" entry. The pet is a mascot for a screenshot-Q&A tool. Different goal entirely from MeowBuddy.

## Takeaway for MeowBuddy
- Different product category: a screen-reading AI assistant that happens to have a pet, vs our companion pet. The emotional job isn't in their pitch at all.
- Their permissions (Accessibility, Screen Recording, Screen Content) are among the heaviest in the cluster — the screen-reading core requires it. Our zero-permissions stance is a clean contrast.
- Context profiles (named, plain-English behavior customization) is a clever idea for an AI assistant, but it's a chatbot-personality feature — not applicable to our no-AI pet.
- "Stealth mode: hide the sprite but keep the AI accessible via hotkey" is a tell — the pet is decoration; the AI is the product. We invert this: the pet is the product, and there's no hidden assistant.
- Useful as a boundary case: this is what the AI-companion cluster looks like when the pet is fully subordinated to the AI. Confirms our read that AI pets are chatbots wearing mascots.
