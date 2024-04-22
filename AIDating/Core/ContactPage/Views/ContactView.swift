//
//  ContactView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-17.
//

import SwiftUI

struct ContactView: View {
    let websiteURL = URL(string: "https://sites.google.com/view/animedatingsim/home")!
    
    var body: some View {
        VStack {
            Text("Thank You!!\n")
                .font(.title)
                .fontWeight(.heavy)
            Text("Thank you for using my app.\n")
            Text("If you want to suggest feedback or learn more  about my app, please check out my website (fill out the google form for feedback).\n")
            Button(action: {
                UIApplication.shared.open(websiteURL, options: [:], completionHandler: nil)
            }) {
                Text("The Website")
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
            Image(uiImage: UIImage(imageLiteralResourceName: "thanks"))
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text("As you can see above, AI generated images have a hard time with text.\n")
            
        }
        .padding()
    }
}

#Preview {
    ContactView()
}
