//
//  MessageBottomBar.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-10.
//

import SwiftUI
import RealmSwift

struct MessageBottomBar: View {
    @Environment(\.realm) private var realm
    @State private var chatText = ""
    @Binding var messages: Results<Message>
    @Binding var refreshFlag: Bool
    
    var body: some View {
        HStack(spacing: 16) {
            TextEditor(text: $chatText)
                .frame(height: 36)
                .onChange(of: chatText) { newValue in
                    if newValue.count > 280 {
                        chatText = String(newValue.prefix(280))
                    }
                    if let lastCharacter = newValue.last, lastCharacter == "\n" {
                        chatText = String(chatText.dropLast())
                        sendAction()
                    }
                }
                .border(chatText.count >= 280 ? Color.red : Color(.init(white: 0.8, alpha: 1)))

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
        
        if refreshFlag {
            EmptyView()
        }
    }
    
    func sendAction() {
        guard !chatText.isEmpty else { return }

        let newMessage = Message(text: chatText, user: true)

        do {
            if let lastMessage = realm.objects(Message.self).sorted(byKeyPath: "timestamp", ascending: false).first{
                if (!(lastMessage.user)) && (lastMessage.text == "") {
                    try realm.write {
                        lastMessage.text = newMessage.text
                        lastMessage.user = true
                        //realm.delete(lastMessage)
                    }
                    /*try realm.write {
                        realm.add(newMessage, update: .error)
                    }*/
                    try realm.write {
                        let tmpMsg = Message(text: "", user: false)
                        realm.add(tmpMsg, update: .error)
                    }
                }
                else {
                    try realm.write {
                        realm.add(newMessage, update: .error)
                    }
                }
            }
            else {
                try realm.write {
                    realm.add(newMessage, update: .error)
                }
            }
        } catch {
#if DEBUG
            print("Error dealing with message: \(error.localizedDescription)")
#endif
        }
        
        refreshFlag.toggle()
        chatText = ""
    }
}



struct MessageBottomBar_Previews: PreviewProvider {
    static var previews: some View {
        let realm = try! Realm()
        let messages = realm.objects(Message.self)

        return MessageBottomBar(messages: .constant(messages), refreshFlag: .constant(false))
            .environment(\.realm, realm)
    }
}

