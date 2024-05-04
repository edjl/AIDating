//
//  PieSector.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-25.
//

import Foundation
import SwiftUI

public class PieSector: Identifiable {
    public let label: String
    public let color: Color
    public let count1: Int
    public let proportion1: Double
    public let count2: Int
    
    public init(label: String, color: Color, count1: Int, proportion1: Double, count2: Int) {
        self.label = label
        self.color = color
        self.count1 = count1
        self.proportion1 = proportion1
        self.count2 = count2
    }
}
