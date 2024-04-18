//
//  PieChartView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-16.
//

import SwiftUI
import Charts

struct PieChartView: View {
    var proportions: [Double]
    var colors: [Color]
    
    var body: some View {
        let startProportions = proportions.indices.map { index in
            proportions[0...index].reduce(0, +) - proportions[index]
        }
        
        GeometryReader { geometry in
            ZStack {
                let slicesNum = startProportions.count
                
                ForEach(0..<slicesNum, id: \.self) { index in
                    let proportionStart = startProportions[index]
                    let proportionAngle = proportions[index]
                    let color = colors[index]
                    
                    if proportionAngle != 0.0 {
                        let normalStart = 360.0 * proportionStart
                        let normalEnd = normalStart + 360.0 * proportionAngle
                        Arc(startAngle: Angle(degrees: -1 * normalEnd + 270), endAngle: Angle(degrees: -1 * normalStart + 270))
                            .fill(color)
                            .frame(width: min(geometry.size.width, geometry.size.height),
                                   height: min(geometry.size.width, geometry.size.height))
                            .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                    }
                }
                
                ForEach(0..<slicesNum, id: \.self) { index in
                    let proportionStart = startProportions[index]
                    let proportionAngle = proportions[index]
                    
                    if proportionAngle != 0.0 {
                        let normalStart = 360.0 * proportionStart
                        let normalEnd = normalStart + 360.0 * proportionAngle
                        Arc(startAngle: Angle(degrees: -1 * normalEnd + 270), endAngle: Angle(degrees: -1 * normalStart + 270))
                            .stroke(Color.black, lineWidth: 0.5)
                            .frame(width: min(geometry.size.width, geometry.size.height),
                                   height: min(geometry.size.width, geometry.size.height))
                            .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                    }
                }
                
            }
        }
    }
}


private extension PieChartView {
    func cumulativeSum(of array: [Double]) -> [Double] {
        var cumulativeSumArray: [Double] = []
        var sum: Double = 0.0

        for element in array {
            sum += element
            cumulativeSumArray.append(sum)
        }

        return cumulativeSumArray
    }
}

#Preview {
    PieChartView(proportions: [0.25, 0.25, 0.2, 0.1, 0.2], colors: [Color.red, Color.yellow, Color.green, Color.blue, Color.purple])
}
