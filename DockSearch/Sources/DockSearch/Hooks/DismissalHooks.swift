//
//  DismissalHooks.swift
//  DockSearch
//

import CydiaSubstrate
import DockSearchC
import Shook
import UIKit

/// Lowers the dock when the user moves on to something else.
@HookGroup
final class DismissalHooks {

    /// Changing Home Screen pages.
    @ClassHook("SBIconScrollView", type: SBIconScrollView.self)
    final class SBIconScrollView_Hook {

        @Hook("_bs_willBeginScrolling")
        func willBeginScrolling() {
            orig.willBeginScrolling()
            SearchBarManager.shared.dismiss()
        }
    }

    /// Unlocking, in case the dock was up when the device locked.
    @ClassHook("CSCoverSheetViewController", type: CSCoverSheetViewController.self)
    final class CSCoverSheetViewController_Hook {

        @Hook("viewWillDisappear:")
        func viewWillDisappear(_ animated: Bool) {
            orig.viewWillDisappear(animated)
            SearchBarManager.shared.dismiss()
        }
    }

    /// Swiping down for Spotlight, which can't open while the dock is up.
    @ClassHook("SBSearchScrollView", type: SBSearchScrollView.self)
    final class SBSearchScrollView_Hook {

        @Hook("gestureRecognizerShouldBegin:")
        func gestureRecognizerShouldBegin(_ recognizer: UIGestureRecognizer) -> Bool {
            !SearchBarManager.shared.isRaised && orig.gestureRecognizerShouldBegin(recognizer)
        }
    }

    /// Opening an app. The display is only an `SBApplication` when an app is in front.
    @ClassHook("SpringBoard", type: SpringBoard.self)
    final class SpringBoard_Hook {

        @Hook("frontDisplayDidChange:")
        func frontDisplayDidChange(_ display: AnyObject?) {
            orig.frontDisplayDidChange(display)
            guard display is SBApplication else { return }
            SearchBarManager.shared.dismiss()
        }
    }
}
