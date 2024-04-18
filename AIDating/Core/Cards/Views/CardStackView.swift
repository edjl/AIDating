//
//  CardStackView.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import SwiftUI

struct CardStackView: View {
    @StateObject var userStats: UserStats
    @StateObject var viewModel = CardsViewModel(service: CardService())
    @State private var isLoading = true
    
    var body: some View {
        VStack(spacing: 16) {
            
            ZStack {
                if viewModel.cardModels.isEmpty {
                    LoadingView()
                        .frame(width: 50, height: 50)
                        .foregroundColor(.blue)
                }
                
                ForEach(viewModel.cardModels) { card in
                    CardView(viewModel: viewModel, userStats: userStats, model: card)
                }
            }
            if !viewModel.cardModels.isEmpty {
                SwipeActionButtonsView(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    CardStackView(userStats: UserStats())
}
