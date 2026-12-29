//
//  PageControlHooks.swift
//  DockSearch
//

import CydiaSubstrate
import DockSearchC
import Shook
import UIKit

/// Moves the page dots closer to the dock, so that the taller dock doesn't push them into the last row of icons.
@HookGroup
final class PageControlHooks {

    @ClassHook("SBRootFolderView", type: SBRootFolderView.self)
    final class SBRootFolderView_Hook {

        @Hook("internalDockPageControlVerticalMargin")
        func internalDockPageControlVerticalMargin() -> CGFloat {
            let margin = orig.internalDockPageControlVerticalMargin()
            // An edge-to-edge dock already has the dots right above it.
            guard target.dockView?.isDockInset() == true else { return margin }
            return margin - 14
        }
    }
}
