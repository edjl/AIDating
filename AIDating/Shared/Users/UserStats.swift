//
//  UserStats.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-15.
//

import SwiftUI

class UserStats: ObservableObject {
    @Published var leftSwipeCount: Int = 0
    @Published var rightSwipeCount: Int = 0
    private let leftSwipeCountKey: String = "leftSwipeKey"
    private let rightSwipeCountKey: String = "rightSwipeKey"
    @Published var swipeCount: [Int] = [0, 0, 0]
    @Published var bufferCount: [Int] = [0, 0, 0]
    private let swipeCountKey: String = "swipeCountKey"
    private let bufferCountKey: String = "bufferCountKey"
    
    @Published var hairLengthCount = [0, 0, 0, 0]
    private let hairLengthCountKey: String = "hairLengthKey"
    @Published var hairColorCount = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    private let hairColorCountKey: String = "hairColorKey"
    @Published var eyeColorCount = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    private let eyeColorCountKey: String = "eyeColorKey"
    @Published var skinToneCount = [0, 0, 0, 0]
    private let skinToneCountKey: String = "skinToneKey"
    @Published var speciesCount = [0, 0, 0, 0, 0, 0]
    private let speciesCountKey: String = "speciesKey"
    
    @Published var selectedImage: UIImage? {
        didSet {
            if let imageData = selectedImage?.jpegData(compressionQuality: 1.0) {
                UserDefaults.standard.set(imageData, forKey: "selectedImage")
            }
        }
    }
    @Published var selectedName: String? {
        didSet {
            UserDefaults.standard.set(selectedName, forKey: "selectedName")
        }
    }
    
    init() {
        loadData()
    }
    init(leftSwipeCount: Int, rightSwipeCount: Int) {
        self.leftSwipeCount = leftSwipeCount
        self.rightSwipeCount = rightSwipeCount
        saveData()
    }
    init(leftSwipeCount: Int, rightSwipeCount: Int, hairLengthCount: [Int], hairColorCount: [Int], eyeColorCount: [Int], skinToneCount: [Int], speciesCount: [Int]) {
        self.leftSwipeCount = leftSwipeCount
        self.rightSwipeCount = rightSwipeCount
        self.hairLengthCount = hairLengthCount
        self.hairColorCount = hairColorCount
        self.eyeColorCount = eyeColorCount
        self.skinToneCount = skinToneCount
        self.speciesCount = speciesCount
        saveData()
    }
    
    func resetBufferCount() {
        loadData()
        let swipeTotal = swipeCount.reduce(0, +)
        let bufferTotal = bufferCount.reduce(0, +)
        
        if swipeTotal != bufferTotal {
            bufferCount = swipeCount
        }
        
        saveData()
    }

    func incrementBufferCount(profile: Profile) {
        loadData()
        if Int(profile.id)! <= 1500 {
            bufferCount[0] += 1
        }
        else if Int(profile.id)! <= 3000 {
            bufferCount[1] += 1
        }
        else if Int(profile.id)! <= 4500 {
            bufferCount[2] += 1
        }
#if DEBUG
        print("bufferCount: \(bufferCount)")
#endif
        saveData()
    }
    func incrementSwipeCount(profile: Profile) {
        if Int(profile.id)! <= 1500 {
            swipeCount[0] += 1
        }
        else if Int(profile.id)! <= 3000 {
            swipeCount[1] += 1
        }
        else if Int(profile.id)! <= 4500 {
            swipeCount[2] += 1
        }
#if DEBUG
        print("swipeCount: \(swipeCount)")
#endif
    }
    
    func reject(profile: Profile) {
        loadData()
        leftSwipeCount += 1
        incrementSwipeCount(profile: profile)
        if !profile.hairLength {
            hairLengthCount[2] += 1
        }
        else {
            hairLengthCount[3] += 1
        }
        hairColorCount[5 + profile.hairColor.toInt()] += 1
        eyeColorCount[5 + profile.eyeColor.toInt()] += 1
        if !profile.skinTone {
            skinToneCount[2] += 1
        }
        else {
            skinToneCount[3] += 1
        }
        speciesCount[3 + profile.species.toInt()] += 1
        saveData()
    }
    func like(profile: Profile) {
        loadData()
        rightSwipeCount += 1
        incrementSwipeCount(profile: profile)
        if !profile.hairLength {
            hairLengthCount[0] += 1
        }
        else {
            hairLengthCount[1] += 1
        }
        hairColorCount[profile.hairColor.toInt()] += 1
        eyeColorCount[profile.eyeColor.toInt()] += 1
        if !profile.skinTone {
            skinToneCount[0] += 1
        }
        else {
            skinToneCount[1] += 1
        }
        speciesCount[profile.species.toInt()] += 1
        saveData()
    }
    
    func getSwipeNum() -> Int {
        leftSwipeCount = UserDefaults.standard.integer(forKey: leftSwipeCountKey)
        rightSwipeCount = UserDefaults.standard.integer(forKey: rightSwipeCountKey)
        return leftSwipeCount + rightSwipeCount
    }
    
    func loadData() {
        leftSwipeCount = UserDefaults.standard.integer(forKey: leftSwipeCountKey)
        rightSwipeCount = UserDefaults.standard.integer(forKey: rightSwipeCountKey)
        
        if let encodedData = UserDefaults.standard.data(forKey: swipeCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            swipeCount = decodedData
                }
            } catch {
#if DEBUG
                print("Swipe Count Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        if let encodedData = UserDefaults.standard.data(forKey: bufferCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            bufferCount = decodedData
                }
            } catch {
#if DEBUG
                print("Buffer Count Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        if let encodedData = UserDefaults.standard.data(forKey: hairLengthCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            hairLengthCount = decodedData
                }
            } catch {
#if DEBUG
                print("HairLength Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        if let encodedData = UserDefaults.standard.data(forKey: hairColorCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            hairColorCount = decodedData
                }
            } catch {
#if DEBUG
                print("HairColor Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        if let encodedData = UserDefaults.standard.data(forKey: eyeColorCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            eyeColorCount = decodedData
                }
            } catch {
#if DEBUG
                print("EyeColor Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        if let encodedData = UserDefaults.standard.data(forKey: skinToneCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            skinToneCount = decodedData
                }
            } catch {
#if DEBUG
                print("SkinTone Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        if let encodedData = UserDefaults.standard.data(forKey: speciesCountKey) {
            do {
                if let decodedData = try NSKeyedUnarchiver.unarchivedObject(ofClasses: [NSArray.self, NSNumber.self], from: encodedData) as? [Int] {
                            speciesCount = decodedData
                }
            } catch {
#if DEBUG
                print("Species Error loading data: \(error.localizedDescription)")
#endif
            }
        }
        
        if let imageData = UserDefaults.standard.data(forKey: "selectedImage"),
           let image = UIImage(data: imageData) {
            self.selectedImage = image
        }
        self.selectedName = UserDefaults.standard.string(forKey: "selectedName")
    }
    
    func saveData() {
        UserDefaults.standard.set(leftSwipeCount, forKey: leftSwipeCountKey)
        UserDefaults.standard.set(rightSwipeCount, forKey: rightSwipeCountKey)
        
        do {
            let encodedData0 = try NSKeyedArchiver.archivedData(withRootObject: swipeCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData0, forKey: swipeCountKey)
            let encodedData1 = try NSKeyedArchiver.archivedData(withRootObject: bufferCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData1, forKey: bufferCountKey)
            let encodedData2 = try NSKeyedArchiver.archivedData(withRootObject: hairLengthCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData2, forKey: hairLengthCountKey)
            let encodedData3 = try NSKeyedArchiver.archivedData(withRootObject: hairColorCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData3, forKey: hairColorCountKey)
            let encodedData4 = try NSKeyedArchiver.archivedData(withRootObject: eyeColorCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData4, forKey: eyeColorCountKey)
            let encodedData5 = try NSKeyedArchiver.archivedData(withRootObject: skinToneCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData5, forKey: skinToneCountKey)
            let encodedData6 = try NSKeyedArchiver.archivedData(withRootObject: speciesCount, requiringSecureCoding: false)
            UserDefaults.standard.set(encodedData6, forKey: speciesCountKey)
        } catch {
            print("Error saving data: \(error.localizedDescription)")
        }
    }
    
    func resetUserDefaults() -> Bool {
        UserDefaults.standard.removeObject(forKey: leftSwipeCountKey)
        UserDefaults.standard.removeObject(forKey: rightSwipeCountKey)
        UserDefaults.standard.removeObject(forKey: swipeCountKey)
        UserDefaults.standard.removeObject(forKey: bufferCountKey)
        UserDefaults.standard.removeObject(forKey: hairLengthCountKey)
        UserDefaults.standard.removeObject(forKey: hairColorCountKey)
        UserDefaults.standard.removeObject(forKey: eyeColorCountKey)
        UserDefaults.standard.removeObject(forKey: skinToneCountKey)
        UserDefaults.standard.removeObject(forKey: speciesCountKey)
        return true
    }
}
