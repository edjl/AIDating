//
//  PieChartCaptionView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-17.
//

import SwiftUI

struct PieChartCaptionView: View {
    var sectors: [PieSector]
    
    var body: some View {
        GeometryReader { geometry in
            HStack {
                VStack {
                    Text("\(sectors[0].label)")
                        .font(.system(size: Constants.captionFontSize(for: geometry.size)))
                        .fontWeight(.regular)
                        .foregroundColor(sectors[0].color)
                        .multilineTextAlignment(.center)
                    //Text("\(sectors[0].count1) (\(Int(round(sectors[0].proportion1*100.0)))%)")
                    Text("\(Int(round(sectors[0].proportion1*100.0)))%")
                        .font(.system(size: Constants.captionFontSize(for: geometry.size)))
                        .fontWeight(.regular)
                        .foregroundColor(sectors[0].color)
                        .multilineTextAlignment(.center)
                }
                
                let slicesNum = sectors.count
                ForEach(1..<slicesNum, id: \.self) { index in
                    Text("-")
                        .font(.footnote)
                        .fontWeight(.regular)
                    VStack {
                        Text("\(sectors[index].label)")
                            .font(.system(size: Constants.captionFontSize(for: geometry.size)))
                            .fontWeight(.regular)
                            .foregroundColor(sectors[index].color)
                            .multilineTextAlignment(.center)
                        //Text("\(sectors[index].count1) (\(Int(round(sectors[index].proportion1*100.0)))%)")
                        Text("\(Int(round(sectors[index].proportion1*100.0)))%")
                            .font(.system(size: Constants.captionFontSize(for: geometry.size)))
                            .fontWeight(.regular)
                            .foregroundColor(sectors[index].color)
                            .multilineTextAlignment(.center)
                    }
                }
            }
            .frame(width: geometry.size.width)
            .alignmentGuide(HorizontalAlignment.center) { _ in geometry.size.width / 2 }
            Spacer()
        }
    }
}

#Preview {
    PieChartCaptionView(sectors:[
        PieSector(label: "Red", color: Color.red, count1: 25, proportion1: 0.25, count2: 30),
        PieSector(label: "Yellow", color: Color.yellow, count1: 10, proportion1: 0.10, count2: 50),
        PieSector(label: "Green", color: Color.green, count1: 20, proportion1: 0.20, count2: 50),
        PieSector(label: "Blue", color: Color.blue, count1: 25, proportion1: 0.25, count2: 25),
        PieSector(label: "Purple", color: Color.purple, count1: 20, proportion1: 0.20, count2: 30)
    ])
}
