//
//  DockHooks.swift
//  DockSearch
//

import CydiaSubstrate
import DockSearchC
import Shook
import UIKit

/// Adds the search bar to the dock and makes room for it.
@HookGroup
final class DockHooks {

    @ClassHook("SBRootFolderController", type: SBRootFolderController.self)
    final class SBRootFolderController_Hook {

        @Hook("viewDidLoad")
        func viewDidLoad() {
            orig.viewDidLoad()
            guard let dockView = target.rootFolderView?.dockView else { return }
            SearchBarManager.shared.install(in: dockView)
        }
    }

    @ClassHook("SBDockView", type: SBDockView.self)
    final class SBDockView_Hook {

        @Hook("dockHeight")
        func dockHeight() -> CGFloat {
            orig.dockHeight() + (SearchBarManager.shared.hasRoom(in: target) ? SearchBarManager.dockExtension : 0)
        }

        @Hook("layoutSubviews")
        func layoutSubviews() {
            orig.layoutSubviews()
            SearchBarManager.shared.layout(in: target)
        }
    }
}
