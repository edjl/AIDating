//
//  Message.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-09.
//

import Foundation
import RealmSwift

class Message: RealmSwift.Object, Identifiable {
    @Persisted(primaryKey: true) var id: ObjectId
    @Persisted var timestamp: Date = Date()
    @Persisted var text: String
    @Persisted var user: Bool

    convenience init(text: String, user: Bool) {
        self.init()
        self.text = text
        self.user = user
    }
}
