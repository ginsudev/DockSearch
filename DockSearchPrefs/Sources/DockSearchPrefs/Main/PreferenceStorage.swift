//
//  PreferenceStorage.swift
//  DockSearchPrefs
//

import Comet
import Foundation
import GSCore

final class PreferenceStorage: ObservableObject {
    private static let registry: String = {
        let directory = "/var/mobile/Library/Preferences".rootify
        // Comet can't save if the directory is missing.
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        return directory + "/com.ginsu.docksearch.plist"
    }()

    // The keys match version 2's settings, so upgrading keeps them.
    @Published(key: "isEnabled", registry: registry) var isEnabled = true
    @Published(key: "searchPrefix", registry: registry) var searchPrefix = SearchEngine.google.prefix
    @Published(key: "hasBG", registry: registry) var showsBackground = true
    @Published(key: "bottomSearch", registry: registry) var isBelowIcons = false
}
