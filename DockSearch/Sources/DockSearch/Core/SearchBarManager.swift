//
//  SearchBarManager.swift
//  DockSearch
//

import DockSearchC
import UIKit

/// Owns the search bar, and raises the dock while it's in use.
final class SearchBarManager {
    static let shared = SearchBarManager()

    /// The extra height that the dock needs to fit the bar.
    static let dockExtension: CGFloat = 60

    private(set) var isRaised = false

    private weak var dockView: SBDockView?
    private var searchBar: SearchBar?

    /// Darkens the raised dock. Its text is white, and from iOS 26 its glass is clear, so icons would show through.
    private let backdrop = UIVisualEffectView()

    private init() { }

    /// Whether the dock runs along the bottom. On some iPhones it's at the side in landscape, with no room for the bar.
    func hasRoom(in dockView: SBDockView) -> Bool {
        dockView.dockEdge == .bottom
    }
}

// MARK: - Layout

extension SearchBarManager {
    func install(in dockView: SBDockView) {
        guard dockView !== self.dockView else { return }
        searchBar?.removeFromSuperview()

        let searchBar = SearchBar(frame: CGRect(x: 0, y: 0, width: dockView.bounds.width, height: 40))
        searchBar.onEditingChanged = { [weak self] isEditing in
            self?.setRaised(isEditing)
        }
        backdrop.isUserInteractionEnabled = false
        backdrop.clipsToBounds = true
        backdrop.layer.cornerCurve = .continuous
        dockView.addSubview(backdrop)
        dockView.addSubview(searchBar)
        self.searchBar = searchBar
        self.dockView = dockView
        dockView.setNeedsLayout()
    }

    func layout(in dockView: SBDockView) {
        guard dockView === self.dockView, let searchBar, let background = dockView.backgroundView else { return }
        let hasRoom = hasRoom(in: dockView)
        let isBelowIcons = PreferenceManager.shared.settings.isBelowIcons
        let space = hasRoom ? Self.dockExtension : 0

        let insets = UIEdgeInsets(top: isBelowIcons ? 0 : space, left: 0, bottom: isBelowIcons ? space : 0, right: 0)
        if let listView = dockView.dockListView, listView.additionalLayoutInsets != insets {
            listView.additionalLayoutInsets = insets
        }

        searchBar.isHidden = !hasRoom
        guard hasRoom else { return }
        // An edge-to-edge dock's background can reach past the dock, to cover the Home Screen's zoom animation.
        let frame = background.frame.intersection(dockView.bounds)
        searchBar.frame = CGRect(
            x: frame.minX + 15,
            y: isBelowIcons ? frame.maxY - 62 : frame.minY + 22,
            width: frame.width - 30,
            height: 40
        )
        if dockView.subviews.last !== searchBar {
            dockView.bringSubviewToFront(searchBar)
        }

        // Behind the icons, which are inside the background from iOS 26 and beside it before.
        if let icons = dockView.subviews.firstIndex(where: { dockView.dockListView?.isDescendant(of: $0) == true }),
           icons == 0 || dockView.subviews[icons - 1] !== backdrop {
            dockView.insertSubview(backdrop, belowSubview: dockView.subviews[icons])
        }
        backdrop.frame = frame
        backdrop.layer.cornerRadius = dockView._visualConfiguration()?.dockBackgroundViewCornerRadius ?? 0
    }
}

// MARK: - Raise / lower

extension SearchBarManager {
    func dismiss() {
        guard isRaised else { return }
        searchBar?.dismiss()
    }

    private func setRaised(_ isRaised: Bool) {
        guard isRaised != self.isRaised, let dockView, let container = dockView.superview else { return }
        self.isRaised = isRaised

        // `center` and `bounds` don't include the transform, unlike `frame`.
        let top = dockView.center.y - dockView.bounds.height / 2
        let offset = container.safeAreaInsets.top + 44 - top
        if isRaised {
            // Hides the part of the background that's normally below the screen.
            dockView.clipsToBounds = true
        }
        UIView.animate(
            withDuration: 0.4,
            delay: 0,
            usingSpringWithDamping: 0.8,
            initialSpringVelocity: 0.4,
            options: .curveEaseInOut
        ) { [backdrop] in
            backdrop.effect = isRaised ? UIBlurEffect(style: .systemThinMaterialDark) : nil
            dockView.transform = isRaised ? CGAffineTransform(translationX: 0, y: offset) : .identity
        } completion: { [weak self] _ in
            guard self?.isRaised == false else { return }
            dockView.clipsToBounds = false
        }
    }
}
