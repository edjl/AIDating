//
//  UserInfoView.swift
//  AIDatingApp
//
//  Created by Edward Lee on 2024-04-14.
//

import SwiftUI

struct ProfileInfoView: View {
    let name: String
    let job: String
    let constellation: String
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(name)
                    .font(.title)
                    .fontWeight(.heavy)
                Spacer()
            }
            Text("\(job) | \(constellation)")
                .font(.subheadline)
                .lineLimit(2)
        }
        .foregroundStyle(.white)
        .padding()
        .background(
            LinearGradient(colors: [.clear, .black], startPoint: .top, endPoint: .bottom)
        )
    }
}

#Preview {
    ProfileInfoView(name: "Eleanor", job: "Nurse", constellation: "Virgo")
}
