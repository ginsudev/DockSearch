//
//  DockSearch.swift
//  DockSearch
//

import DockSearchC
import UIKit

// MARK: - Tweak

@objc(DockSearchTweak)
@objcMembers
public final class DockSearchTweak: NSObject {

    public static func setup() {
        PreferenceManager.shared.loadSettings()
        guard PreferenceManager.shared.settings.isEnabled else { return }

        DockHooks.activate()
        PageControlHooks.activate()
        DismissalHooks.activate()
        SearchFieldHooks.activate()
    }
}
