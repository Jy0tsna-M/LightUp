//
//  HomeScreen.swift
//  LightUp
//
//  Created by SaiJyotsna on 08/12/25.
//

import Foundation
import SwiftUI

class ThemeManager: ObservableObject {
    @Published var isLightMode: Bool = false
}

class RopePhysics: ObservableObject {
    @Published var swingTime: Double = 0
    @Published var isSwinging: Bool = false

    private var timer: Timer?

    func start() {
        if timer != nil { return }

        timer = Timer.scheduledTimer(withTimeInterval: 0.016, repeats: true) { _ in
            DispatchQueue.main.async {
                if self.isSwinging {
                    self.swingTime += 0.12
                    
                    if self.swingTime > 18 {
                        self.isSwinging = false
                        self.swingTime = 0
                    }
                }
            }
        }
    }

    deinit {
        timer?.invalidate()
    }
}

struct HomeScreen: View {

    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {

        ZStack(alignment: .topTrailing) {

            VStack(spacing: 20) {
                Text("Hello There!")
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)

                Text("Switching themes the old-school way, give the string a pull!")
                    .font(.headline)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            BulbPullToggle()
                .padding(.top, 50)
                .padding(.trailing, 25)
        }
    }
}

