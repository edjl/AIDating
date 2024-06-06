//
//  Constants.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import SwiftUI

struct Constants {
    
    static var screenCutoff: CGFloat {
        if UIDevice.current.userInterfaceIdiom == .pad {
            (UIScreen.main.bounds.width / 2) * 0.66
        }
        else {
            (UIScreen.main.bounds.width / 2) * 0.78
        }
    }
    static var cardWidth: CGFloat {
        UIScreen.main.bounds.width - 20
    }
    static var cardHeight: CGFloat {
        UIScreen.main.bounds.height / 1.45
    }
    
    static var cardQueueSize: Int {
        5
    }
    
    static let minFontSize: CGFloat = 12
    static let maxFontSize: CGFloat = 50
    static func titleFontSize(for size: CGSize) -> CGFloat {
        let scaleFactor = size.width / 160
        let dynamicFontSize = min(max(Constants.minFontSize * scaleFactor, Constants.minFontSize), Constants.maxFontSize)
        return dynamicFontSize
    }
    static func subtitleFontSize(for size: CGSize) -> CGFloat {
        let scaleFactor = size.width / 220
        let dynamicFontSize = min(max(Constants.minFontSize * scaleFactor, Constants.minFontSize), Constants.maxFontSize)
        return dynamicFontSize
    }
    static func fontSize(for size: CGSize) -> CGFloat {
        let scaleFactor = size.width / 290
        let dynamicFontSize = min(max(Constants.minFontSize * scaleFactor, Constants.minFontSize), Constants.maxFontSize)
        return dynamicFontSize
    }
    static func captionFontSize(for size: CGSize) -> CGFloat {
        let scaleFactor = size.width / 475
        let dynamicFontSize = min(max(Constants.minFontSize * scaleFactor, Constants.minFontSize), Constants.maxFontSize)
        return dynamicFontSize
    }
    
}
