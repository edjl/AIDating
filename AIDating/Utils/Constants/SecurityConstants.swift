//
//  SecurityConstants.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-18.
//

import Foundation

struct SecurityConstants {
    static func getImageLink(id: String) -> String {
        return "https://firebasestorage.googleapis.com/v0/b/ai-dating-app-66c85.appspot.com/o/images%2F\(id).png?alt=media"
    }
    
    static let collection = "AI-Profiles"
    
    static var maxCardNum: Int {
        300
    }
}
