//
//  MessageHeader.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-10.
//

import SwiftUI
import FirebaseCore
import FirebaseFirestore
import FirebaseStorage
import UIKit

struct MessageHeader: View {
    @ObservedObject var userStats: UserStats
    
    var body: some View {
        HStack {
            if userStats.selectedName == nil {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .foregroundColor(.gray)
                    .frame(width: 75, height: 75)
                Text("Unknown")
                 .font(.title)
                 .fontWeight(.heavy)
                 .padding(.vertical)
            }
            else {
                Image(uiImage: userStats.selectedImage!)
                    .resizable()
                    .foregroundColor(.gray)
                    .frame(width: 50, height: 75)
                Text(userStats.selectedName!)
                 .font(.title)
                 .fontWeight(.heavy)
                 .padding(.vertical)
            }
        }
    }
    
}

#Preview {
    MessageHeader(userStats: UserStats())
}
