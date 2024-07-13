//
//  MessageRow.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-10.
//

import SwiftUI
import RealmSwift

struct MessageRow: View {
    var message: Message
    @State private var circle1Offset: CGFloat = 0
    @State private var circle2Offset: CGFloat = 0
    @State private var circle3Offset: CGFloat = 0
    
    var body: some View {
        HStack {
            if message.user {
                Spacer()
                Text("\(message.text)")
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(8.0)
                    .overlay(
                        Triangle()
                            .fill(Color.blue)
                            .frame(width: 20, height: 13.5)
                            .offset(x: -5, y: 10),
                        alignment: .bottomTrailing
                    )
                    .padding()
            } 
            else if message.text == "" {
                ZStack {
                    Text("Typing")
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
            else {
                Text("\(message.text)")
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.green)
                    .cornerRadius(8.0)
                    .overlay(
                        Triangle()
                            .fill(Color.green)
                            .frame(width: 20, height: 13.5)
                            .offset(x: 5, y: 10),
                        alignment: .bottomLeading
                    )
                    .padding()
                Spacer()
            }
        }
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}


#Preview {
    MessageRow(message: Message(text: "Test Message.", user: false))
}
