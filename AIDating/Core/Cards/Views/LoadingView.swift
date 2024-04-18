//
//  LoadingView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-18.
//

import SwiftUI

struct LoadingView: View {
    @State private var isAnimating = false
    
    var body: some View {
        Circle()
            .trim(from: 0, to: 0.8)
            .stroke(Color.blue, lineWidth: 4)
            .frame(width: 50, height: 50)
            .rotationEffect(Angle(degrees: isAnimating ? 360 : 0))
            .onAppear {
                withAnimation(Animation.linear(duration: 1).repeatForever(autoreverses: false)) {
                    self.isAnimating = true
                }
                self.isAnimating = true
            }
            .onDisappear {
                self.isAnimating = false
            }
    }
}

#Preview {
    LoadingView()
}
