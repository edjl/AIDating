//
//  MessageView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-09.
//

import SwiftUI

struct MessageView: View {
    var profile: Profile?
    @State var chatText = ""
    
    var body: some View {
        VStack {
            Text((profile?.firstName) ?? "")
                .font(.title)
                .fontWeight(.heavy)
            ScrollView {
                ForEach(0..<20) { num in
                    HStack{
                        Spacer()
                        HStack {
                            Text("Fake MSG for now!!")
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8.0)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
                HStack{ Spacer() }
            }
            .background(Color(.init(white: 0.95, alpha: 1)))
            
            messageBottomBar
        }
            
    }
    
    
    private var messageBottomBar: some View {
        HStack (spacing: 16) {
            TextEditor(text: $chatText)
                .frame(height: 36)
                .onChange(of: chatText) { newValue in
                    if newValue.count > 280 {
                        chatText = String(newValue.prefix(280))
                    }
                }
                .border(chatText.count >= 280 ? Color.red : Color(.init(white: 0.8, alpha: 1)))
                .onSubmit {
                    sendAction()
                }
            
            Button(action: {
                sendAction()
            }) {
                Text("Send")
                    .foregroundColor(.white)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(Color.blue)
            .cornerRadius(4)
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
    
    
    func sendAction() {
    }
}

#Preview {
    MessageView(profile: MockData.profiles[2])
}
