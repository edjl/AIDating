//
//  Profile.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import Foundation
import UIKit

struct Profile: Identifiable, Hashable {
    
    let id: String
    let firstName: String
    let job: String
    let constellation: String
    var image: UIImage
    
    let eyeColor: ProfileImageColor
    let hairColor: ProfileImageColor
    let hairLength: Bool
    let skinTone: Bool
    let species: Species

}
