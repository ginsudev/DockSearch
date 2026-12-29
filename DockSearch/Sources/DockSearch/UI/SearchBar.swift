//
//  SearchBar.swift
//  DockSearch
//

import DockSearchC
import GSCore
import UIKit

/// App Library's search bar, with the browser's icon in place of the magnifying glass.
final class SearchBar: SBHSearchBar {
    var onEditingChanged: ((Bool) -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        // For the Cancel button, which is shown on a dark background.
        tintColor = .white
        setUpTextField()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func dismiss() {
        searchTextField.resignFirstResponder()
        setShowsCancelButton(false, animated: true)
    }

    private func setUpTextField() {
        let browser = BrowserResolver.resolve()

        let button = UIButton(
            frame: searchTextField._frameForLeftView(withinBounds: searchTextField.bounds, alignment: 1)
        )
        button.addTarget(self, action: #selector(openBrowser), for: .touchUpInside)
        button.setImage(UIImage.icon(bundleIdentifier: browser), for: .normal)
        button.imageView?.contentMode = .scaleAspectFit
        searchTextField.leftView = button

        let application = SBApplicationController.sharedInstance()?.application(withBundleIdentifier: browser)
        button.accessibilityLabel = application?.displayName
        searchTextField.placeholder = application?.displayName ?? "Search"
        searchTextField.setAlignmentBehavior(1, animated: false)
    }

    @objc private func openBrowser() {
        OpenBrowserUseCase()()
    }
}

// MARK: - Appearance

extension SearchBar {
    override func didAddSubview(_ subview: UIView) {
        super.didAddSubview(subview)

        // App Library's blur for the top of the screen.
        if subview == backgroundView {
            subview.removeFromSuperview()
        }
    }
}

// MARK: - Editing

extension SearchBar {
    override func textFieldDidBeginEditing(_ textField: UITextField) {
        super.textFieldDidBeginEditing(textField)
        onEditingChanged?(true)
    }

    /// Also called when something else closes the keyboard, so the dock never stays up without it.
    override func textFieldDidEndEditing(_ textField: UITextField) {
        super.textFieldDidEndEditing(textField)
        onEditingChanged?(false)
    }

    override func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        SearchUseCase()(for: textField.text ?? "")
        textField.text = nil
        dismiss()
        return super.textFieldShouldReturn(textField)
    }

    override func _cancelButtonTapped(_ sender: Any?) {
        super._cancelButtonTapped(sender)
        dismiss()
    }
}
