// SPDX-License-Identifier: MIT
//
// CatSchedulerTests.swift
// MeowBuddyTests
//
// Host-less logic tests for the Core scheduler. These run fast and need no UI
// because MeowBuddyCore is a static library with no UI framework dependencies.

@testable import MeowBuddyCore
import Testing

@Suite("CatScheduler")
struct CatSchedulerTests {
    @Test("purr when roll < 0.45")
    func purrWeight() {
        let scheduler = CatScheduler(random: FixedRandom(values: [0.0, 0.1, 0.44]))
        #expect(scheduler.nextAction() == .purr)
        #expect(scheduler.nextAction() == .purr)
        #expect(scheduler.nextAction() == .purr)
    }

    @Test("sleep when 0.45 <= roll < 0.85")
    func sleepWeight() {
        let scheduler = CatScheduler(random: FixedRandom(values: [0.45, 0.6, 0.84]))
        #expect(scheduler.nextAction() == .sleep)
        #expect(scheduler.nextAction() == .sleep)
        #expect(scheduler.nextAction() == .sleep)
    }

    @Test("slowBlink when roll >= 0.85")
    func slowBlinkWeight() {
        let scheduler = CatScheduler(random: FixedRandom(values: [0.85, 0.99, 0.999]))
        #expect(scheduler.nextAction() == .slowBlink)
        #expect(scheduler.nextAction() == .slowBlink)
        #expect(scheduler.nextAction() == .slowBlink)
    }

    @Test("CatAction labels are present and non-empty")
    func actionLabels() {
        for action in CatAction.allCases {
            #expect(!action.label.isEmpty)
        }
    }
}

/// Deterministic random source for tests — returns the supplied values in order.
/// A class (not a struct) because `nextDouble()` is non-mutating per the
/// protocol, but the fake must advance internal state across calls.
/// `@unchecked Sendable` is safe here: tests are single-threaded.
private final class FixedRandom: CatRandomSource, @unchecked Sendable {
    let values: [Double]
    private var index = 0

    init(values: [Double]) {
        self.values = values
    }

    func nextDouble() -> Double {
        let currentIndex = index
        index += 1
        if currentIndex < values.count {
            return values[currentIndex]
        }
        return values.last ?? 0
    }
}
