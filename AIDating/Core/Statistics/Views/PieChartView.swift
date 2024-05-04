//
//  CustomPieChartView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-16.
//

import SwiftUI
import Charts

struct CustomPieChartView: View {
    @Environment(\.colorScheme) var colorScheme
    var sectors: [PieSector]
    @State private var selectedSector: Int?
    @State private var graphText = "Click on a Sector!"
    @State private var textColor: Color = Color.gray
    
    var body: some View {
        let total1 = sectors.reduce(0) { $0 + $1.count1 }
        let proportionSum1 = cumulativeSum(of: sectors, total: total1)
        let slicesNum = proportionSum1.count
        
        GeometryReader { geometry in
            VStack {
                ZStack {
                    ForEach(0..<slicesNum, id: \.self) { index in
                        let proportionStart = proportionSum1[index]
                        let proportionAngle = Double(sectors[index].count1) / Double(total1)
                        let color = sectors[index].color
                        
                        if proportionAngle != 0.0 {
                            let normalStart = 360.0 * proportionStart
                            let normalEnd = normalStart + 360.0 * proportionAngle
                            Arc(startAngle: Angle(degrees: -1 * normalEnd + 270), endAngle: Angle(degrees: -1 * normalStart + 270))
                                .fill(color)
                                .frame(width: min(geometry.size.width, geometry.size.height),
                                       height: min(geometry.size.width, geometry.size.height))
                                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                                .onTapGesture {
                                    if selectedSector == index {
                                        selectedSector = nil
                                        graphText = "Click on a Sector!"
                                        textColor = colorScheme == .dark ? Color.white : Color.black
                                    }
                                    else {
                                        selectedSector = index
                                        let percentage = "\(Int(100.0 * Double(sectors[index].count1) / Double(sectors[index].count2)))%"
                                        graphText = "\(sectors[index].count1) / \(sectors[index].count2) (\(percentage))"
                                        textColor = sectors[index].color
                                    }
                                }
                                .opacity(selectedSector == nil ? 1: (selectedSector == index ? 1 : 0.4))
                        }
                    }
                    
                    ForEach(0..<slicesNum, id: \.self) { index in
                        let proportionStart = proportionSum1[index]
                        let proportionAngle = Double(sectors[index].count1) / Double(total1)
                        if proportionAngle != 0.0 {
                            let normalStart = 360.0 * proportionStart
                            let normalEnd = normalStart + 360.0 * proportionAngle
                            Arc(startAngle: Angle(degrees: -1 * normalEnd + 270), endAngle: Angle(degrees: -1 * normalStart + 270))
                                .stroke(colorScheme == .dark ? Color.black : Color.white, lineWidth: 5.0)
                                .frame(width: min(geometry.size.width, geometry.size.height),
                                       height: min(geometry.size.width, geometry.size.height))
                                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                        }
                    }
                    
                    Circle()
                        .fill(colorScheme == .dark ? Color.black : Color.white)
                        .frame(width: UIScreen.main.bounds.width * 0.5, height: UIScreen.main.bounds.width * 0.45)
                        .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                    Text(graphText)
                        .font(.system(size: Constants.fontSize(for: geometry.size)))
                        .fontWeight(.medium)
                        .foregroundColor(selectedSector != nil ? textColor : ((colorScheme == .dark) ? Color.white : Color.black))
                        .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                    
                }
                
            }
        }
    }
}


private extension CustomPieChartView {
    func cumulativeSum(of array: [PieSector], total: Int) -> [Double] {
        var cumulativeSumArray: [Double] = [0.0]
        var sum: Double = 0.0

        for element in array.dropLast() {
            sum += Double(element.count1) / Double(total)
            cumulativeSumArray.append(sum)
        }

        return cumulativeSumArray
    }
}

#Preview {
    CustomPieChartView(sectors:[
        PieSector(label: "Red", color: Color.red, count1: 25, proportion1: 0.25, count2: 30),
        PieSector(label: "Yellow", color: Color.yellow, count1: 10, proportion1: 0.10, count2: 50),
        PieSector(label: "Green", color: Color.green, count1: 20, proportion1: 0.20, count2: 50),
        PieSector(label: "Blue", color: Color.blue, count1: 25, proportion1: 0.25, count2: 25),
        PieSector(label: "Purple", color: Color.purple, count1: 20, proportion1: 0.20, count2: 30)
    ])
}
