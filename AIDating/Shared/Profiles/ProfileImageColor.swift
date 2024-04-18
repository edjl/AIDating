//
//  Color.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-16.
//

import Foundation

enum ProfileImageColor: String, CaseIterable {
    case Red
    case Yellow
    case Green
    case Blue
    case Purple
    
    func toInt() -> Int {
        return ProfileImageColor.allCases.firstIndex(of: self) ?? 0
    }
}
