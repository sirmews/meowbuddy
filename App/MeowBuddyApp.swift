// SPDX-License-Identifier: MIT
//
// MeowBuddyApp.swift
// MeowBuddy
//
// The @main entry point and composition root. Owns the menu-bar status item,
// the cat sprite window, and wires Core (the brain) to Rendering/Audio (the body).

import AppKit
import SwiftUI

@main
struct MeowBuddyApp: App {
    @NSApplicationDelegateAdaptor(MeowBuddyAppDelegate.self) private var appDelegate

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}
