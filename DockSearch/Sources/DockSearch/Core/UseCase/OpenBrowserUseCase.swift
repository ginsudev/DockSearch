//
//  OpenBrowserUseCase.swift
//  DockSearch
//

import GSCore

/// Opens the browser without searching.
struct OpenBrowserUseCase {
    func callAsFunction() {
        ApplicationService().open(app: .custom(BrowserResolver.resolve()))
    }
}
