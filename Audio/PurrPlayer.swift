// SPDX-License-Identifier: MIT
//
// PurrPlayer.swift
// MeowBuddy
//
// Audio playback for the purr. All AVFoundation lives in Audio/. v1 skeleton;
// concrete DND/fullscreen/audio-device handling is an open item (risks.md R6).

import AVFoundation
import MeowBuddyCore

/// Plays the purr sound for a `CatAction.purr`. Stub for v1.
final class PurrPlayer {
    private var player: AVAudioPlayer?

    func playPurr() {
        // TODO: load bundled purr asset; respect DND/fullscreen (risks.md R6).
    }
}
