//
//  LightUpApp.swift
//  LightUp
//
//  Created by SaiJyotsna on 08/12/25.
//

import SwiftUI

@main
struct BulbThemeDemoApp: App {
    @StateObject var themeManager = ThemeManager()

    var body: some Scene {
        WindowGroup {
            HomeScreen()
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.isLightMode ? .light : .dark)
        }
    }
}

