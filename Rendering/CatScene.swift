// SPDX-License-Identifier: MIT
//
// CatScene.swift
// MeowBuddy
//
// The SpriteKit scene that renders the cat. All SpriteKit node construction
// lives in Rendering/ — never in Core or App.

import SpriteKit

/// A minimal scene that will host the cat sprite. Skeleton for v1.
final class CatScene: SKScene {
    override func didMove(to view: SKView) {
        super.didMove(to: view)
        backgroundColor = .clear
    }
}
