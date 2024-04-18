//
//  Species.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-16.
//

import Foundation

enum Species: String, CaseIterable {
    case Human
    case Elf
    case Cat
    
    func toInt() -> Int {
        return Species.allCases.firstIndex(of: self) ?? 0
    }
}
