//
//  PreferenceManager.swift
//  DockSearch
//

import Foundation
import GSCore

final class PreferenceManager {
    static let shared = PreferenceManager()

    private static let path = "/var/mobile/Library/Preferences/com.ginsu.docksearch.plist".rootify

    private(set) var settings = Settings(withDictionary: [:])

    private init() { }

    func loadSettings() {
        settings = .init(withDictionary: URL(fileURLWithPath: Self.path).plistDict())
    }
}

/// The keys match version 2's settings, so upgrading keeps them.
struct Settings {
    let isEnabled: Bool
    /// The start of a search's address. The search itself goes on the end.
    let searchPrefix: String
    let showsBackground: Bool
    let isBelowIcons: Bool

    init(withDictionary dict: [String: Any]) {
        func value<T>(_ key: String, _ defaultValue: T) -> T {
            dict[key] as? T ?? defaultValue
        }

        isEnabled = value("isEnabled", true)
        searchPrefix = value("searchPrefix", "https://www.google.com/search?q=")
        showsBackground = value("hasBG", true)
        isBelowIcons = value("bottomSearch", false)
    }
}
