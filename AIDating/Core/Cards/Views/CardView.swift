//
//  CardView.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import SwiftUI

struct CardView: View {
    @ObservedObject var viewModel: CardsViewModel
    @ObservedObject var userStats: UserStats
    @State private var xOffset: CGFloat = 0
    @State private var degrees: Double = 0
    
    let model: CardModel
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ZStack(alignment: .top) {
                Image(uiImage: model.profile.image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .scaledToFill()
                SwipeActionIndicatorView(xOffset: $xOffset)
            }
            .aspectRatio(contentMode: .fit)
            
            ProfileInfoView(name: model.profile.firstName, job: model.profile.job, constellation: model.profile.constellation)
                .padding(.horizontal)
        }
        .onReceive(viewModel.$buttonSwipeAction, perform: { action in
            onReceiveSwipeAction(action)
        })
        .aspectRatio(contentMode: .fit)
        .frame(width: Constants.cardWidth, height: Constants.cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .offset(x: xOffset)
        .rotationEffect(.degrees(degrees))
        .animation(/*@START_MENU_TOKEN@*/.easeIn/*@END_MENU_TOKEN@*/, value: xOffset)
        .gesture(
            DragGesture()
                .onChanged(onDragChanged)
                .onEnded(onDragEnded)
        )
    }
    
}


private extension CardView {
    func returnToCenter() {
        xOffset = 0
        degrees = 0
    }
    func setChatProfile() {
        userStats.selectedImage = model.profile.image
        userStats.selectedName = model.profile.firstName
    }
    func swipeRight() {
        if #available(iOS 17.0, *) {
            withAnimation {
                if UIDevice.current.userInterfaceIdiom == .pad {
                    xOffset = 1500
                    degrees = 36
                } else {
                    xOffset = 500
                    degrees = 12
                }
            }
        completion: {
            userStats.like(profile: model.profile)
            viewModel.removeCard(model)
        }
        } else {
            if UIDevice.current.userInterfaceIdiom == .pad {
                xOffset = 1500
                degrees = 36
            } else {
                xOffset = 500
                degrees = 12
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                userStats.reject(profile: model.profile)
                viewModel.removeCard(model)
            }
        }
    }
    func swipeLeft() {
        if #available(iOS 17.0, *) {
            withAnimation {
                if UIDevice.current.userInterfaceIdiom == .pad {
                    xOffset = -1500
                    degrees = -36
                } else {
                    xOffset = -500
                    degrees = -12
                }
            }
        completion: {
            userStats.reject(profile: model.profile)
            viewModel.removeCard(model)
        }
        } else {
            if UIDevice.current.userInterfaceIdiom == .pad {
                xOffset = -1500
                degrees = -36
            } else {
                xOffset = -500
                degrees = -12
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                userStats.reject(profile: model.profile)
                viewModel.removeCard(model)
            }
        }
    }
    
    func onReceiveSwipeAction(_ action: SwipeAction?) {
        guard let action else { return }
        let topCard = viewModel.cardModels.last
        if topCard == model {
            switch action {
            case.reject:
                swipeLeft()
            case.like:
                swipeRight()
            case.chat:
                setChatProfile()
                swipeRight()
            }
        }
    }
}

private extension CardView {
    func onDragChanged(_ value: _ChangedGesture<DragGesture>.Value) {
        xOffset = value.translation.width
        degrees = Double(value.translation.width / 25)
    }
    
    func onDragEnded(_ value: _ChangedGesture<DragGesture>.Value) {
        let width = value.translation.width
        
        if abs(width) <= abs(Constants.screenCutoff) {
            returnToCenter()
        }
        else if width >= Constants.screenCutoff {
            swipeRight()
        }
        else {
            swipeLeft()
        }
    }
}


#Preview {
    CardView(
        viewModel: CardsViewModel(service: CardService()),
        userStats: UserStats(),
        model: CardModel(profile: MockData.profiles[2])
    )
}
