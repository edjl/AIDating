//
//  ContentView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-15.
//

import SwiftUI

struct MainTabView: View {
    @StateObject var userStats: UserStats
    
    var body: some View {
        TabView {
            CardStackView(userStats: userStats)
                .tabItem { Image(systemName: "flame") }
                .tag(0)
            StatisticsView(userStats: userStats)
                .tabItem { Image(systemName: "chart.bar") }
                .tag(1)
            MessageView(profile: MockData.profiles[2])
                .tabItem { Image(systemName: "bubble.left.and.bubble.right") }
                .tag(2)
            ContactView()
                .tabItem { Image(systemName: "info.circle") }
                .tag(2)
        }
    }
}

#Preview {
    MainTabView(userStats: UserStats())
}
