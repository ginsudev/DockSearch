//
//  SearchUseCase.swift
//  DockSearch
//

import UIKit

/// Searches for some text, or opens it if it's a web address.
struct SearchUseCase {
    func callAsFunction(for text: String) {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, let url = address(in: text) ?? searchURL(for: text) else { return }
        UIApplication.shared.open(url)
    }

    private func address(in text: String) -> URL? {
        guard let url = URL(string: text), url.scheme != nil, url.host != nil else { return nil }
        return url
    }

    private func searchURL(for text: String) -> URL? {
        // These are allowed in a query, but would end the search early or change it.
        let allowed = CharacterSet.urlQueryAllowed.subtracting(CharacterSet(charactersIn: "&+=?#"))
        return text.addingPercentEncoding(withAllowedCharacters: allowed)
            .flatMap { URL(string: PreferenceManager.shared.settings.searchPrefix + $0) }
    }
}
