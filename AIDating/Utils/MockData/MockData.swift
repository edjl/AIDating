//
//  MockData.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import Foundation
import UIKit

struct MockData {
    static let profiles: [Profile] = [
        .init(
            id: NSUUID().uuidString,
            firstName: "Eleanor",
            job: "Nurse",
            constellation: "Virgo",
            image: UIImage(imageLiteralResourceName: "1"),
            eyeColor: ProfileImageColor.Red,
            hairColor: ProfileImageColor.Red,
            hairLength: true,
            skinTone: true,
            species: Species.Human
        ),
        .init(
            id: NSUUID().uuidString,
            firstName: "Elizabeth",
            job: "Teacher",
            constellation: "Tauros",
            image: UIImage(imageLiteralResourceName: "2"),
            eyeColor: ProfileImageColor.Red,
            hairColor: ProfileImageColor.Red,
            hairLength: true,
            skinTone: true,
            species: Species.Human
        ),
        .init(
            id: NSUUID().uuidString,
            firstName: "Georgina",
            job: "Server",
            constellation: "Leo",
            image: UIImage(imageLiteralResourceName: "3"),
            eyeColor: ProfileImageColor.Red,
            hairColor: ProfileImageColor.Red,
            hairLength: true,
            skinTone: true,
            species: Species.Human
        ),
        
        .init(
            id: NSUUID().uuidString,
            firstName: "Matilda",
            job: "Realtor",
            constellation: "Scorpio",
            image: UIImage(imageLiteralResourceName: "4"),
            eyeColor: ProfileImageColor.Red,
            hairColor: ProfileImageColor.Red,
            hairLength: true,
            skinTone: true,
            species: Species.Human
        ),
    ]
}
