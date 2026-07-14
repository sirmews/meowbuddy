// SPDX-License-Identifier: MIT
//
// MeowBuddyAppDelegate.swift
// MeowBuddy
//
// Owns the NSStatusItem and the transparent always-on-top cat window.
// Composition root: constructs the Core scheduler and wires it to rendering/audio.

import AppKit
import MeowBuddyCore

final class MeowBuddyAppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem?

    func applicationDidFinishLaunching(_: Notification) {
        // LSUIElement keeps the app out of the Dock — it lives in the menu bar.
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        configureStatusItem()
    }

    private func configureStatusItem() {
        guard let button = statusItem?.button else { return }
        button.image = NSImage(
            systemSymbolName: "cat.fill",
            accessibilityDescription: "MeowBuddy"
        )
    }
}
