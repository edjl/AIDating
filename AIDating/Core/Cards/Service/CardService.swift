//
//  CardService.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import Foundation
import FirebaseCore
import FirebaseFirestore
import FirebaseStorage
import UIKit


struct CardService {
    private let userStats = UserStats()
    
    func downloadImage(from url: URL, completion: @escaping (UIImage?) -> Void) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
#if DEBUG
                print("Error downloading image: \(error?.localizedDescription ?? "Unknown error")")
#endif
                completion(nil)
                return
            }
            
            guard let image = UIImage(data: data) else {
#if DEBUG
                print("Invalid image data")
#endif
                completion(nil)
                return
            }
            
            completion(image)
        }.resume()
    }
    
    
    func fetchOneCardModel(id: String) async throws -> Profile {
#if DEBUG
        print("Get id \(id)")
#endif
        let semaphore = DispatchSemaphore(value: 0)
        var firstName = ""
        var job = ""
        var constellation = ""
        var eyeColor = ProfileImageColor.Red
        var hairColor = ProfileImageColor.Red
        var hairLength = true
        var skinTone = true
        var species = Species.Human
        var img: UIImage = UIImage(imageLiteralResourceName: "1")
        let db = Firestore.firestore()
        
        do {
            let docSnapshot = try await db.collection(SecurityConstants.collection).document("\(id)").getDocument()
            
            let dataDict = docSnapshot.data()
            let textDict = dataDict?["Text"] as? [String: Any]
            job = textDict?["Job"] as? String ?? ""
            constellation = textDict?["Constellation"] as? String ?? ""
            firstName = textDict?["Name"] as? String ?? ""
            
            let imageDict = dataDict?["Image"] as? [String: Any]
            eyeColor = ProfileImageColor(rawValue: (imageDict?["Eyes"] as? [String: Any])?["Color"] as! String) ?? ProfileImageColor.Red
            hairColor = ProfileImageColor(rawValue: (imageDict?["Hair"] as? [String: Any])?["Color"] as! String) ?? ProfileImageColor.Red
            hairLength = (imageDict?["Hair"] as? [String: Any])?["Length"] as? Bool ?? false
            skinTone = (imageDict?["Skin"] as? [String: Any])?["Tone"] as? Bool ?? false
            species = Species(rawValue: imageDict?["Species"] as! String) ?? Species.Human
        } catch {
#if DEBUG
            print("Error getting document: \(error.localizedDescription)")
#endif
        }
        
        let imageUrl = URL(string: SecurityConstants.getImageLink(id: id))!
        downloadImage(from: imageUrl) { image in
            if let image = image {
                img = image
            } else {
#if DEBUG
                print("Failed to download image")
#endif
            }
            semaphore.signal()
        }
        
        semaphore.wait()
        return Profile(
            id: id,
            firstName: firstName,
            job: job,
            constellation: constellation,
            image: img,
            eyeColor: eyeColor,
            hairColor: hairColor,
            hairLength: hairLength,
            skinTone: skinTone,
            species: species
        )
    }
    
    
    func getNextProfileId() -> Int {
        let categorySize: [Int] = SecurityConstants.counter.map { $0.end - $0.start + 1 }
        var remaining: [Int] = categorySize
        var currLoop = Int.max

        for i in 0...remaining.count - 1 {
            if userStats.bufferCount[i] / categorySize[i] < currLoop {
                currLoop = userStats.bufferCount[i] / categorySize[i]
            }
            remaining[i] -= userStats.bufferCount[i] % categorySize[i]
        }
        for i in 0...remaining.count - 1 {
            if userStats.bufferCount[i] / categorySize[i] > currLoop {
                remaining[i] = 0
            }
        }
#if DEBUG
                print("remaining: \(remaining)")
#endif
        let total = remaining.reduce(0, +)
        let randomValue = Int.random(in: 0..<total)
        var cumulativeSum = 0
        var index = 0

        for i in 0...remaining.count - 1 {
            cumulativeSum += remaining[i]
            if randomValue < cumulativeSum {
                index = i
                break
            }
        }
        
        let profileId = SecurityConstants.counter[index].start + userStats.bufferCount[index]
        return profileId
    }
    
    
    func fetchCardModels() async throws -> [CardModel] {
        var profiles: [Profile] = []
        userStats.resetBufferCount()
        
        for _ in 0...Constants.cardQueueSize - 1 {
            let id = getNextProfileId()
            await profiles.append(try fetchOneCardModel(id: "\(id)"))
            userStats.incrementBufferCount(profile: profiles.last!)
        }
        
        profiles.reverse()
        return profiles.map({ CardModel(profile: $0) })
    }
    
    
    func addCardModel(completion: @escaping (Result<CardModel, Error>) -> Void) {
        Task {
            do {
#if DEBUG
                print("swipe num: \(userStats.getSwipeNum())")
#endif
                let id = getNextProfileId()
                let profile = try await fetchOneCardModel(id: "\(id)")
                userStats.incrementBufferCount(profile: profile)
                let cardModel = CardModel(profile: profile)
                completion(.success(cardModel))
            } catch {
                completion(.failure(error))
            }
        }
    }
    
}
