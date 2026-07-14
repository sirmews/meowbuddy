// SPDX-License-Identifier: MIT
//
// CatScheduler.swift
// MeowBuddyCore
//
// Decides which action the cat performs and when. Deterministic and injectable:
// the random source is a protocol so tests can drive exact sequences.

import Foundation

/// A source of randomness the scheduler can consult.
/// Conforming `SystemRandomNumberGenerator` (the default) in production;
/// a deterministic fake in tests.
public protocol CatRandomSource: Sendable {
    /// A uniformly distributed double in `[0, 1)`.
    func nextDouble() -> Double
}

/// The default production random source — wraps the system generator.
public struct SystemCatRandom: CatRandomSource, Sendable {
    public init() {}

    public func nextDouble() -> Double {
        var gen = SystemRandomNumberGenerator()
        return Double.random(in: 0 ..< 1, using: &gen)
    }
}

/// Picks a `CatAction` for the cat to perform, weighted toward calm states.
public struct CatScheduler: Sendable {
    private let random: any CatRandomSource

    public init(random: any CatRandomSource = SystemCatRandom()) {
        self.random = random
    }

    /// Choose an action from the full vocabulary. Weighted so purr and sleep
    /// are more common than the (more expressive) slow blink.
    public func nextAction() -> CatAction {
        let roll = random.nextDouble()
        if roll < 0.45 {
            return .purr
        }
        if roll < 0.85 {
            return .sleep
        }
        return .slowBlink
    }
}
