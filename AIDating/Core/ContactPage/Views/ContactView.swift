//
//  ContactView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-17.
//

import SwiftUI

struct ContactView: View {
    let paypalURL = URL(string: "https://www.paypal.com/paypalme/36war61")!
    
    var body: some View {
        VStack {
            Text("Thank You!!\n")
                .font(.title)
                .fontWeight(.heavy)
            Text("Thank you for using my app.\n")
            Text("If you can, please donate to my PayPal (no hard feelings if you don't).\nThis money will be used to pay for the $99/year I pay to get this app on the App store.\nIf the app gets popular enough, I will also use the money to upgrade my Firebase version.\n")
            Button(action: {
                UIApplication.shared.open(paypalURL, options: [:], completionHandler: nil)
            }) {
                Text("Donate via PayPal")
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
            Image(uiImage: UIImage(imageLiteralResourceName: "plz_donate"))
                .resizable()
            
        }
        .padding()
    }
}

#Preview {
    ContactView()
}
