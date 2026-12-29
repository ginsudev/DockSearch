//
//  SearchEngineView.swift
//  DockSearchPrefs
//

import Comet
import GSCore
import SwiftUI

struct SearchEngineView: View {
    @EnvironmentObject var preferenceStorage: PreferenceStorage

    var body: some View {
        Form {
            Section {
                ForEach(SearchEngine.allCases) { engine in
                    Button {
                        preferenceStorage.searchPrefix = engine.prefix
                    } label: {
                        HStack {
                            Text(engine.rawValue)
                                .foregroundColor(.primary)
                            Spacer()
                            CheckmarkView(isSelected: engine.prefix == preferenceStorage.searchPrefix)
                        }
                    }
                }
            } footer: {
                Text(Copy.searchEngineFooter)
            }
        }
        .navigationTitle(Copy.searchEngine)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                AlertRespringButton()
            }
        }
    }
}

struct SearchEngineView_Previews: PreviewProvider {
    static var previews: some View {
        SearchEngineView()
            .environmentObject(PreferenceStorage())
    }
}
