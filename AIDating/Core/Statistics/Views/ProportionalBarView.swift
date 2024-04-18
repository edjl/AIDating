//
//  ProportionalBarView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-15.
//

import SwiftUI

struct ProportionalBarView: View {
    let value1: Int
    let value2: Int
    
    var body: some View {
        let total = Double(value1 + value2)
        if total != 0 {
            let prop1 = Double(value1) / total
            let prop2 = Double(value2) / total
            GeometryReader { geometry in
                HStack(spacing: 0) {
                    Rectangle()
                        .fill(Color.red)
                        .frame(width: CGFloat(prop1) * geometry.size.width)
                        .overlay(
                            Group {
                                if round(prop1 * 100) >= 15 {
                                    Text("\(Int(round(prop1 * 100)))%")
                                        .foregroundColor(.white)
                                        .font(.footnote)
                                        .fontWeight(.regular)
                                }
                            }
                        )
                    
                    Rectangle()
                        .fill(Color.green)
                        .frame(width: CGFloat(prop2) * geometry.size.width)
                        .overlay(
                            Group {
                                if round(prop2 * 100) >= 15 {
                                    Text("\(Int(round(prop2 * 100)))%")
                                        .foregroundColor(.white)
                                        .font(.footnote)
                                        .fontWeight(.regular)
                                }
                            }
                        )
                }
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 0.5)
                )
            }
        }
    }
}

#Preview {
    ProportionalBarView(value1: 34, value2: 34)
}
