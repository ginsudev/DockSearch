//
//  SearchFieldHooks.swift
//  DockSearch
//

import CydiaSubstrate
import DockSearchC
import Shook
import UIKit

/// Adjusts how the search bar's text field is styled.
@HookGroup
final class SearchFieldHooks {

    @ClassHook("SBHSearchTextField", type: SBHSearchTextField.self)
    final class SBHSearchTextField_Hook {

        /// App Library uses this class too, so this only changes our own bar.
        @Hook("updateVisualStyling")
        func updateVisualStyling() {
            orig.updateVisualStyling()
            guard target.superview is SearchBar else { return }

            // It tints the left view, which would hide the icon's colours.
            target.leftView?.mt_removeAllVisualStyling()

            guard !PreferenceManager.shared.settings.showsBackground else { return }
            // The background is glass from iOS 26, and a blurred view before.
            if #available(iOS 26.0, *) {
                target._setBackground(nil)
            } else {
                target.subviews.filter { $0 is MTMaterialView }.forEach { $0.isHidden = true }
            }
        }
    }
}
