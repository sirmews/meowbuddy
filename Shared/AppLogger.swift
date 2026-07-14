// SPDX-License-Identifier: MIT
//
// AppLogger.swift
// MeowBuddy
//
// One os.Logger per category. No print() in shipping code — use these.

import OSLog

/// Centralized log categories. Each subsystem/category pair is reused so logs
/// are filterable in Console.app and `log` CLI.
enum AppLogger {
    private static let subsystem = "com.sirmews.meowbuddy"

    static let app = Logger(subsystem: subsystem, category: "app")
    static let rendering = Logger(subsystem: subsystem, category: "rendering")
    static let audio = Logger(subsystem: subsystem, category: "audio")
    static let core = Logger(subsystem: subsystem, category: "core")
}
