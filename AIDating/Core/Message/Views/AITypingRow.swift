//
//  AITypingRow.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-12.
//

import SwiftUI

struct AITypingRow: View {
    let typingText: String
    
    @State private var circle1Offset: CGFloat = 0
    @State private var circle2Offset: CGFloat = 0
    @State private var circle3Offset: CGFloat = 0
    
    var body: some View {
        ZStack {
            Text(typingText)
                .padding()
                .foregroundColor(.green)
                .background(.green)
                .cornerRadius(8.0)
                .overlay(
                    Triangle()
                        .fill(Color.green)
                        .frame(width: 20, height: 13.5)
                        .offset(x: 5, y: 10),
                    alignment: .bottomLeading
                )
                .padding()
            HStack {
                Circle()
                    .foregroundColor(.white)
                    .frame(width: 10, height: 10)
                    .offset(x: 0, y: circle1Offset)
                
                Circle()
                    .foregroundColor(.white)
                    .frame(width: 10, height: 10)
                    .offset(x: 0, y: circle2Offset)
                
                Circle()
                    .foregroundColor(.white)
                    .frame(width: 10, height: 10)
                    .offset(x: 0, y: circle3Offset)
                
            }
        }
        .onAppear {
            withAnimation(Animation.easeInOut(duration: 0.5).repeatForever()) {
                self.circle1Offset = -5
            }
            withAnimation(Animation.easeInOut(duration: 0.5).repeatForever().delay(0.2)) {
                self.circle2Offset = -5
            }
            withAnimation(Animation.easeInOut(duration: 0.5).repeatForever().delay(0.4)) {
                self.circle3Offset = -5
            }
        }
        Spacer()
    }
}

struct AITypingRow_Previews: PreviewProvider {
    static var previews: some View {
        AITypingRow(typingText: "Typing")
    }
}
