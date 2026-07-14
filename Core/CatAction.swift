// SPDX-License-Identifier: MIT
//
// CatAction.swift
// MeowBuddyCore
//
// The cat's action vocabulary. Pure value types — no UI framework dependencies.
// This is the heart of MeowBuddy's behavior and lives in Core precisely so it
// can be tested without SpriteKit, AppKit, or AVFoundation.

import Foundation

/// The comforting actions the cat can perform.
public enum CatAction: Sendable, Equatable, CaseIterable {
    /// A sustained purr — the signature action for v1.
    case purr
    /// The cat falls asleep; a gentle, low-motion state.
    case sleep
    /// A slow, deliberate blink — the "I trust you" greeting.
    case slowBlink

    /// Human-readable label for menus and accessibility.
    public var label: String {
        switch self {
        case .purr: "Purr"
        case .sleep: "Sleep"
        case .slowBlink: "Slow blink"
        }
    }
}
