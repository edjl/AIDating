//
//  CardModel.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import Foundation

struct CardModel {
    let profile: Profile
}

extension CardModel: Identifiable, Hashable {
    var id: String { return profile.id }
}
