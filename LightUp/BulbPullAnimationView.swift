//
//  ContentView.swift
//  LightUp
//
//  Created by SaiJyotsna on 08/12/25.
//

import SwiftUI

struct BulbPullToggle: View {

    @EnvironmentObject var themeManager: ThemeManager
    @StateObject var physics = RopePhysics()

    @State private var pullOffset: CGFloat = 0
    let threshold: CGFloat = 55

    var body: some View {

        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(Color.yellow)
                    .frame(width: 110, height: 110)   // ← FIXED SIZE ALWAYS
                    .opacity(themeManager.isLightMode ? 0.4 : 0)
                    .blur(radius: themeManager.isLightMode ? 30 : 0)
                    .animation(.easeInOut(duration: 0.45), value: themeManager.isLightMode)

                Image(systemName: "lightbulb.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 34)
                    .foregroundColor(themeManager.isLightMode ? .yellow : .gray)
            }
            .padding(.bottom, -25)
            RopeView(
                pullOffset: pullOffset,
                physics: physics
            )
            .frame(width: 40, height: 70)
            Circle()
                .fill(themeManager.isLightMode ? .black : .white)
                .frame(width: 20, height: 20)
                .offset(y: pullOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            pullOffset = max(0, value.translation.height)
                        }
                        .onEnded { _ in
                            if pullOffset > threshold {
                                withAnimation(.easeInOut) {
                                    themeManager.isLightMode.toggle()
                                }
                            }
                            physics.isSwinging = true
                            physics.swingTime = 0
                            withAnimation(.spring(response: 0.45, dampingFraction: 0.55)) {
                                pullOffset = 0
                            }
                        }
                )
        }
        .onAppear {
            physics.start()
        }
    }
}

struct RopeView: View {
    var pullOffset: CGFloat
    @ObservedObject var physics: RopePhysics

    var body: some View {
        Canvas { context, size in

            let width = size.width
            let height = size.height
            let start = CGPoint(x: width / 2, y: 0)
            let end   = CGPoint(x: width / 2, y: height)
            let amplitude: CGFloat = physics.isSwinging ? 14 : 0
            let decay = exp(-0.25 * physics.swingTime)
            let swingX = amplitude * CGFloat(sin(physics.swingTime)) * decay
            let control = CGPoint(
                x: width/2 + swingX,
                y: height/2 + pullOffset * 0.25
            )

            var path = Path()
            path.move(to: start)
            path.addQuadCurve(to: end, control: control)

            context.stroke(path, with: .color(.gray), lineWidth: 3)
        }
    }
}

#Preview {
    HomeScreen()
}
