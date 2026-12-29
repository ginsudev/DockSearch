//
//  AppearanceView.swift
//  DockSearchPrefs
//

import Comet
import GSCore
import SwiftUI

struct AppearanceView: View {
    @EnvironmentObject var preferenceStorage: PreferenceStorage

    var body: some View {
        Form {
            Toggle(isOn: $preferenceStorage.showsBackground) {
                SubtitleText(title: Copy.background, subtitle: Copy.backgroundDesc)
            }
            Toggle(isOn: $preferenceStorage.isBelowIcons) {
                SubtitleText(title: Copy.belowIcons, subtitle: Copy.belowIconsDesc)
            }
        }
        .navigationTitle(Copy.appearance)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                AlertRespringButton()
            }
        }
    }
}

struct AppearanceView_Previews: PreviewProvider {
    static var previews: some View {
        AppearanceView()
            .environmentObject(PreferenceStorage())
    }
}
