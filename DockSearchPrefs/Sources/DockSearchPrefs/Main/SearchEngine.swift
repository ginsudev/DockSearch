//
//  SearchEngine.swift
//  DockSearchPrefs
//

enum SearchEngine: String, CaseIterable, Identifiable {
    case google = "Google"
    case baidu = "Baidu"
    case bing = "Bing"
    case yahoo = "Yahoo"
    case duckDuckGo = "DuckDuckGo"
    case youTube = "YouTube"

    var id: Self { self }

    /// The start of a search's address. The search itself goes on the end.
    var prefix: String {
        switch self {
        case .google: return "https://www.google.com/search?q="
        case .baidu: return "https://www.baidu.com/s?wd="
        case .bing: return "https://www.bing.com/search?q="
        case .yahoo: return "https://au.search.yahoo.com/search?p="
        case .duckDuckGo: return "https://duckduckgo.com/?q="
        case .youTube: return "youtube:///results?q="
        }
    }
}
