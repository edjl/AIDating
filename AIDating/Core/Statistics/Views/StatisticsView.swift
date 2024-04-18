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
        
        ScrollView {
            Text("Swipe Statistics")
                .font(.title)
                .fontWeight(.heavy)
                .padding(.bottom, CGFloat(15))
            
            let leftSwipesCount = userStats.leftSwipeCount
            let rightSwipesCount = userStats.rightSwipeCount
            
            var yellowColor: Color {
                colorScheme == .dark ? .yellow : Color(red: 0.95, green: 0.75, blue: 0.0)
            }
            
            VStack(alignment: .leading, spacing: 0, content: {
                Text("Total Swipes: \(totalSwipes)")
                    .font(.title2)
                    .fontWeight(.medium)
                ProportionalBarView(value1: leftSwipesCount, value2: rightSwipesCount)
                    .frame(minHeight: 25)
                    .padding(.horizontal)
                    .padding(.bottom, padding)
                
                if rightSwipesCount >= 20 {
                    var shortColor: Color {
                        colorScheme == .dark ? .white : .gray
                    }
                    var longColor: Color {
                        colorScheme == .dark ? .gray : .black
                    }
                    
                    let proportions = [Double(userStats.hairLengthCount[0]) / Double(rightSwipesCount), Double(userStats.hairLengthCount[1]) / Double(rightSwipesCount)]
                    Text("Hair Length:")
                        .font(.title2)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    PieChartView(proportions: proportions, colors: [shortColor, longColor])
                        .frame(height: Constants.cardWidth - 100)
                    PieChartCaptionView(texts: ["Short", "Long"], counts: userStats.hairLengthCount, proportions: proportions, colors: [shortColor, longColor])
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, padding)
                }
                
                if rightSwipesCount >= 50 {
                    
                    let proportionsHair = [Double(userStats.hairColorCount[0]) / Double(rightSwipesCount), Double(userStats.hairColorCount[1]) / Double(rightSwipesCount), Double(userStats.hairColorCount[2]) / Double(rightSwipesCount), Double(userStats.hairColorCount[3]) / Double(rightSwipesCount), Double(userStats.hairColorCount[4]) / Double(rightSwipesCount)]
                    
                    Text("Hair Color:")
                        .font(.title2)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    PieChartView(proportions: proportionsHair, colors: [Color.red, yellowColor, Color.green, Color.blue, Color.purple])
                        .frame(height: Constants.cardWidth - 100)
                    PieChartCaptionView(texts: ["Red", "Yellow", "Green", "Blue", "Purple"], counts: userStats.hairColorCount, proportions: proportionsHair, colors: [Color.red, yellowColor, Color.green, Color.blue, Color.purple])
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, padding)
                    
                    let proportionsEyes = [Double(userStats.eyeColorCount[0]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[1]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[2]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[3]) / Double(rightSwipesCount), Double(userStats.eyeColorCount[4]) / Double(rightSwipesCount)]
                    
                    Text("Eye Color:")
                        .font(.title2)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    PieChartView(proportions: proportionsEyes, colors: [Color.red, yellowColor, Color.green, Color.blue, Color.purple])
                        .frame(height: Constants.cardWidth - 100)
                    PieChartCaptionView(texts: ["Red", "Yellow", "Green", "Blue", "Purple"], counts: userStats.eyeColorCount, proportions: proportionsEyes, colors: [Color.red, yellowColor, Color.green, Color.blue, Color.purple])
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, padding)
                }
                
                if rightSwipesCount >= 20 {
                    let proportions = [Double(userStats.skinToneCount[0]) / Double(rightSwipesCount), Double(userStats.skinToneCount[1]) / Double(rightSwipesCount)]
                    Text("Skin Tone:")
                        .font(.title2)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    PieChartView(proportions: proportions, colors: [Color.orange, Color.brown])
                        .frame(height: Constants.cardWidth - 100)
                    PieChartCaptionView(texts: ["Light", "Dark"], counts: userStats.skinToneCount, proportions: proportions, colors: [Color.orange, Color.brown])
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, padding)
                }
                
                if rightSwipesCount >= 30 {
                    let proportions = [Double(userStats.speciesCount[0]) / Double(rightSwipesCount), Double(userStats.speciesCount[1]) / Double(rightSwipesCount), Double(userStats.speciesCount[2]) / Double(rightSwipesCount)]
                    Text("Species:")
                        .font(.title2)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    PieChartView(proportions: proportions, colors: [Color.orange, Color.green, Color.blue])
                        .frame(height: Constants.cardWidth - 100)
                    PieChartCaptionView(texts: ["Human", "Elf", "Cat"], counts: userStats.speciesCount, proportions: proportions, colors: [Color.orange, Color.green, Color.blue])
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, padding)
                }
            })
            
        }
        .padding(.horizontal, 10)
    }
}

#Preview {
    StatisticsView(userStats: UserStats(
        leftSwipeCount: 15,
        rightSwipeCount: 85,
        hairLengthCount: [50, 35],
        hairColorCount: [10, 5, 30, 20, 20],
        eyeColorCount: [25, 15, 25, 10, 10],
        skinToneCount: [50, 35],
        speciesCount: [20, 30, 35]
    ))
}
