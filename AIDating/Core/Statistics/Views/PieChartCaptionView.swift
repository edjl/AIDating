//
//  PieChartCaptionView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-17.
//

import SwiftUI

struct PieChartCaptionView: View {
    var texts: [String]
    var counts: [Int]
    var proportions: [Double]
    var colors: [Color]
    
    var body: some View {
        HStack {
            let firstText = "\(texts[0]) \(counts[0]) (\(Int(round(proportions[0]*100.0)))%)"
            Text(firstText)
                .font(.system(size: UIFont.preferredFont(forTextStyle: .footnote).pointSize + 1))
                .fontWeight(.regular)
                .foregroundColor(colors[0])
                .multilineTextAlignment(.center)
            
            let slicesNum = texts.count
            ForEach(1..<slicesNum, id: \.self) { index in
                Text("-")
                    .font(.caption)
                    .fontWeight(.regular)
                let followingText = "\(texts[index]) \(counts[index]) (\(Int(round(proportions[index]*100.0)))%)"
                Text(followingText)
                    .font(.system(size: UIFont.preferredFont(forTextStyle: .footnote).pointSize + 1))
                    .fontWeight(.regular)
                    .foregroundColor(colors[index])
                    .multilineTextAlignment(.center)
            }
        }
    }
}

#Preview {
    PieChartCaptionView(texts: ["Human", "Elf", "Cat"], counts: [30, 25, 25], proportions: [0.375, 0.3125, 0.3125], colors: [Color.red, Color.orange, Color.yellow])
}
