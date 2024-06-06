//
//  StatisticsView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-15.
//

import SwiftUI
import UIKit
import Charts

struct StatisticsView: View {
    @Environment(\.colorScheme) var colorScheme
    @ObservedObject var userStats: UserStats
    var body: some View {
        let totalSwipes = userStats.leftSwipeCount + userStats.rightSwipeCount
        let padding = CGFloat(30)
        
        let leftSwipesCount = userStats.leftSwipeCount
        let rightSwipesCount = userStats.rightSwipeCount
        var yellowColor: Color {
            colorScheme == .dark ? .yellow : Color(red: 0.95, green: 0.75, blue: 0.0)
        }
        var shortColor: Color {
            colorScheme == .dark ? .white : .gray
        }
        var longColor: Color {
            colorScheme == .dark ? .gray : .black
        }
        
        GeometryReader { geometry in
            ScrollView {
                Text("Swipe Statistics")
                    .font(.system(size: Constants.titleFontSize(for: geometry.size)))
                    .fontWeight(.heavy)
                    .padding(.bottom, Constants.titleFontSize(for: geometry.size) * 0.75)
                    .multilineTextAlignment(.center)
                
                
                VStack(alignment: .leading, spacing: 0, content: {
                    Text("Total Swipes: \(totalSwipes)")
                        .font(.system(size: Constants.subtitleFontSize(for: geometry.size)))
                        .fontWeight(.medium)
                    ProportionalBarView(value1: leftSwipesCount, value2: rightSwipesCount)
                        .frame(minHeight: 25)
                        .padding(.horizontal)
                        .padding(.bottom, Constants.titleFontSize(for: geometry.size))
                    
                    if rightSwipesCount >= 10 {
                        
                        let proportionsHairLength = [Double(userStats.hairLengthCount[0]) / Double(rightSwipesCount), Double(userStats.hairLengthCount[1]) / Double(rightSwipesCount)]
                        let sectorsHairLength = [
                            PieSector(
                                label: "Short",
                                color: shortColor,
                                count1: userStats.hairLengthCount[0],
                                proportion1: proportionsHairLength[0],
                                count2: userStats.hairLengthCount[0] + userStats.hairLengthCount[2]),
                            PieSector(
                                label: "Long",
                                color: longColor,
                                count1: userStats.hairLengthCount[1],
                                proportion1: proportionsHairLength[1],
                                count2: userStats.hairLengthCount[1] + userStats.hairLengthCount[3])
                        ]
                        
                        Text("Hair Length:")
                            .font(.system(size: Constants.subtitleFontSize(for: geometry.size)))
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        CustomPieChartView(sectors: sectorsHairLength)
                            .frame(height: Constants.cardWidth - 100)
                        PieChartCaptionView(sectors: sectorsHairLength)
                            .padding(.bottom, Constants.titleFontSize(for: geometry.size) * 1.5)
                        
                        
                        if rightSwipesCount >= 25 {
                            let proportionsHair = [Double(userStats.hairColorCount[0]) / Double(rightSwipesCount), Double(userStats.hairColorCount[1]) / Double(rightSwipesCount), Double(userStats.hairColorCount[2]) / Double(rightSwipesCount), Double(userStats.hairColorCount[3]) / Double(rightSwipesCount), Double(userStats.hairColorCount[4]) / Double(rightSwipesCount)]
                            let sectorsHairColor = [
                                PieSector(
                                    label: "Red",
                                    color: Color.red,
                                    count1: userStats.hairColorCount[0],
                                    proportion1: proportionsHair[0],
                                    count2: userStats.hairColorCount[0] + userStats.hairColorCount[5]),
                                PieSector(
                                    label: "Yellow",
                                    color: yellowColor,
                                    count1: userStats.hairColorCount[1],
                                    proportion1: proportionsHair[1],
                                    count2: userStats.hairColorCount[1] + userStats.hairColorCount[6]),
                                PieSector(
                                    label: "Green",
                                    color: Color.green,
                                    count1: userStats.hairColorCount[2],
                                    proportion1: proportionsHair[2],
                                    count2: userStats.hairColorCount[2] + userStats.hairColorCount[7]),
                                PieSector(
                                    label: "Blue",
                                    color: Color.blue,
                                    count1: userStats.hairColorCount[3],
                                    proportion1: proportionsHair[3],
                                    count2: userStats.hairColorCount[3] + userStats.hairColorCount[8]),
                                PieSector(
                                    label: "Purple",
                                    color: Color.purple,
                                    count1: userStats.hairColorCount[4],
                                    proportion1: proportionsHair[4],
                                    count2: userStats.hairColorCount[4] + userStats.hairColorCount[9])
                            ]
                            
                            Text("Hair Color:")
                                .font(.system(size: Constants.subtitleFontSize(for: geometry.size)))
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            CustomPieChartView(sectors: sectorsHairColor)
                                .frame(height: Constants.cardWidth - 100)
                            PieChartCaptionView(sectors: sectorsHairColor)
                                .padding(.bottom, Constants.titleFontSize(for: geometry.size) * 1.5)
                            
                            
                            let proportionsEyes = [Double(userStats.eyeColorCount[0]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[1]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[2]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[3]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[4]) / Double(rightSwipesCount)]
                            let sectorsEyes = [
                                PieSector(
                                    label: "Red",
                                    color: Color.red,
                                    count1: userStats.eyeColorCount[0],
                                    proportion1: proportionsEyes[0],
                                    count2: userStats.eyeColorCount[0] + userStats.eyeColorCount[5]),
                                PieSector(
                                    label: "Yellow",
                                    color: yellowColor,
                                    count1: userStats.eyeColorCount[1],
                                    proportion1: proportionsEyes[1],
                                    count2: userStats.eyeColorCount[1] + userStats.eyeColorCount[6]),
                                PieSector(
                                    label: "Green",
                                    color: Color.green,
                                    count1: userStats.eyeColorCount[2],
                                    proportion1: proportionsEyes[2],
                                    count2: userStats.eyeColorCount[2] + userStats.eyeColorCount[7]),
                                PieSector(
                                    label: "Blue",
                                    color: Color.blue,
                                    count1: userStats.eyeColorCount[3],
                                    proportion1: proportionsEyes[3],
                                    count2: userStats.eyeColorCount[3] + userStats.eyeColorCount[8]),
                                PieSector(
                                    label: "Purple",
                                    color: Color.purple,
                                    count1: userStats.eyeColorCount[4],
                                    proportion1: proportionsEyes[4],
                                    count2: userStats.eyeColorCount[4] + userStats.eyeColorCount[9])
                            ]
                            
                            Text("Eye Color:")
                                .font(.system(size: Constants.subtitleFontSize(for: geometry.size)))
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            CustomPieChartView(sectors: sectorsEyes)
                                .frame(height: Constants.cardWidth - 100)
                            PieChartCaptionView(sectors: sectorsEyes)
                                .padding(.bottom, Constants.titleFontSize(for: geometry.size) * 1.5)
                        }
                        
                        
                        let proportionsSkinTone = [Double(userStats.skinToneCount[0]) / Double(rightSwipesCount), Double(userStats.skinToneCount[1]) / Double(rightSwipesCount)]
                        let sectorsSkinTone = [PieSector(
                                label: "Light",
                                color: Color.orange,
                                count1: userStats.skinToneCount[0],
                                proportion1: proportionsSkinTone[0],
                                count2: userStats.skinToneCount[0] + userStats.skinToneCount[2]),
                            PieSector(
                                label: "Dark",
                                color: Color.brown,
                                count1: userStats.skinToneCount[1],
                                proportion1: proportionsSkinTone[1],
                                count2: userStats.skinToneCount[1] + userStats.skinToneCount[3])
                        ]
                        Text("Skin Tone:")
                            .font(.system(size: Constants.subtitleFontSize(for: geometry.size)))
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        CustomPieChartView(sectors: sectorsSkinTone)
                            .frame(height: Constants.cardWidth - 100)
                        PieChartCaptionView(sectors: sectorsSkinTone)
                            .padding(.bottom, Constants.titleFontSize(for: geometry.size) * 1.5)
                        
                        
                        if rightSwipesCount >= 15 {
                            let proportionsSpecies = [Double(userStats.speciesCount[0]) / Double(rightSwipesCount), Double(userStats.speciesCount[1]) / Double(rightSwipesCount), Double(userStats.speciesCount[2]) / Double(rightSwipesCount)]
                            let sectorsSpecies = [
                                PieSector(
                                    label: "Human",
                                    color: Color.orange,
                                    count1: userStats.speciesCount[0],
                                    proportion1: proportionsSpecies[0],
                                    count2: userStats.speciesCount[0] + userStats.speciesCount[3]),
                                PieSector(
                                    label: "Elf",
                                    color: Color.green,
                                    count1: userStats.speciesCount[1],
                                    proportion1: proportionsSpecies[1],
                                    count2: userStats.speciesCount[1] + userStats.speciesCount[4]),
                                PieSector(
                                    label: "Cat",
                                    color: Color.blue,
                                    count1: userStats.speciesCount[2],
                                    proportion1: proportionsSpecies[2],
                                    count2: userStats.speciesCount[2] + userStats.speciesCount[5])
                            ]
                            Text("Species:")
                                .font(.system(size: Constants.subtitleFontSize(for: geometry.size)))
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            CustomPieChartView(sectors: sectorsSpecies)
                                .frame(height: Constants.cardWidth - 100)
                            PieChartCaptionView(sectors: sectorsSpecies)
                                .padding(.bottom, Constants.titleFontSize(for: geometry.size) * 1.5)
                        }
                    }
                })
            }
        }
        .padding(.horizontal, 10)
    }
}

#Preview {
    StatisticsView(userStats: UserStats(
        leftSwipeCount: 15,
        rightSwipeCount: 85,
        hairLengthCount: [50, 35, 5, 10],
        hairColorCount: [10, 5, 30, 20, 20, 1, 1, 3, 4, 6],
        eyeColorCount: [20, 10, 21, 21, 13, 2, 22, 1, 1, 1],
        skinToneCount: [50, 35, 3, 12],
        speciesCount: [20, 30, 35, 5, 5, 5]
    ))
}
