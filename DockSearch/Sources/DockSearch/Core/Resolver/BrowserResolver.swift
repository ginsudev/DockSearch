//
//  BrowserResolver.swift
//  DockSearch
//

import DockSearchC

/// Finds the app that searches open in.
enum BrowserResolver {
    static func resolve() -> String {
        if PreferenceManager.shared.settings.searchPrefix.hasPrefix("youtube:") {
            return "com.google.ios.youtube"
        }
        return SearchUIDefaultBrowserAppIconImage.defaultBrowserBundleIdentifier() ?? "com.apple.mobilesafari"
    }
}
