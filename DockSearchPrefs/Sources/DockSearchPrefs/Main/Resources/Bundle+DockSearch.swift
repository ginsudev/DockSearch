//
//  Bundle+DockSearch.swift
//  DockSearchPrefs
//

import Foundation
import GSCore

extension Bundle {
    static var dockSearch: Bundle {
        Bundle(path: "/Library/PreferenceBundles/DockSearchPrefs.bundle/".rootify)!
    }
}
