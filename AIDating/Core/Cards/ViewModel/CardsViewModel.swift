//
//  CardsViewModel.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import Foundation

@MainActor
class CardsViewModel: ObservableObject {
    @Published var cardModels = [CardModel]()
    @Published var buttonSwipeAction: SwipeAction?
    
    private let service: CardService
    
    init(service: CardService) {
        self.service = service
        Task { await fetchCardModels() }
    }
    
    
    func fetchCardModels() async {
#if DEBUG
        print("Fetching models")
#endif
        do {
            self.cardModels = try await service.fetchCardModels()
        } catch {
#if DEBUG
            print("Failed to fetch cards with error: \(error)")
#endif
        }
    }
    
    
    func removeCard(_ card: CardModel) {
        cardModels.removeLast()
#if DEBUG
        print("Removed \(card.id) \(card.profile.firstName)")
#endif
        
        
        service.addCardModel { [weak self] result in
            switch result {
            case .success(let cardModel):
                DispatchQueue.main.async {
                    self?.cardModels.insert(cardModel, at: 0)
                }
#if DEBUG
                print("Card model added:", cardModel.profile.firstName)
#endif
            case .failure(let error):
#if DEBUG
                print("Error adding card model:", error)
#endif
            }
        }
        
    }
}
