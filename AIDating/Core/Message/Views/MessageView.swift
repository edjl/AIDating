//
//  MessageView.swift
//  AIDating
//
//  Created by Edward Lee on 2024-07-09.
//

import SwiftUI
import RealmSwift

struct MessageView: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.realm) private var realm
    @ObservedResults(Message.self) var messages
    
    @State private var messageCount: Int = 0
    @State private var chatText = ""
    @State private var typingText = "Typing"
    @State private var aiThinking = false
    @State private var latestId: ObjectId?
    @ObservedObject var userStats: UserStats
    @State private var refreshFlag = false

    var body: some View {
        VStack {
            MessageHeader(userStats: userStats)
                .onTapGesture {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }

            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(messages) { message in
                            MessageRow(message: message)
                                .id(message.id) // Ensure each message has a unique ID
                        }
                        
                        // Add a sentinel view at the bottom to represent the end of the list
                        Color.clear
                            .id("endOfMessages") // Unique ID for the end position
                            .frame(height: 0) // Just takes space, no visible content
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    
                    HStack { Spacer() }
                    
                    if refreshFlag {
                        EmptyView()
                    }
                }
                .background(
                    colorScheme == .dark ? Color(.init(white: 0.1, alpha: 1)) : Color(.init(white: 0.95, alpha: 1))
                )
                .onChange(of: messages.count) { newCount in
                    print("Scrolling: \n\(messages.last)")
                    withAnimation(.easeInOut(duration: 1.0)) {
                        proxy.scrollTo("endOfMessages", anchor: .bottom)
                    }
                    handleMessagesChange(proxy: proxy, newCount: newCount)
                }
                .onAppear() {
                    aiThinking = false
                    if let last = messages.last {
                        if !last.user && last.text == "" {
                            removeAIThinkingMessage()
                        }
                        else {
                            withAnimation(.easeInOut(duration: 1.0)) {
                                proxy.scrollTo(last.id)
                            }
                        }
                    }
                    messageCount = messages.count
                }
                .onTapGesture {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
                .background(
                    GeometryReader { geometry in
                        Color.clear.preference(key: ScrollOffsetKey.self, value: geometry.frame(in: .global).maxY)
                    }
                )
            }

            MessageBottomBar(messages: .constant(messages), refreshFlag: $refreshFlag)
        }
    }
    
    private func handleMessagesChange(proxy: ScrollViewProxy, newCount: Int) {
        if let last = messages.last {
            while messages.count > 30 {
                removeEarliest()
            }
            if !aiThinking && last.user && latestId != last.id {
                latestId = last.id
                aiThinking = true
                
                Task {
                    if let response = await ChatAPI.sendMessage(message: last.text) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
                            // Remove the AI thinking message
                            aiThinking = false
                            removeAIThinkingMessage()

                            // Add the new message received from the AI
                            let newMessage = Message(text: response, user: false)
                            do {
                                try realm.write {
                                    realm.add(newMessage, update: .error)
                                }
                            } catch {
                                print("Error adding message: \(error.localizedDescription)")
                            }
                            
                        }
                    } else {
                        print("Failed to get response from AI")
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    addAIThinking()
                }
            }
        }
        messageCount = newCount
    }
    
    private func removeEarliest() {
        do {
            try realm.write {
                let messagesToDelete = realm.objects(Message.self).sorted(byKeyPath: "timestamp", ascending: true).prefix(1)
                realm.delete(messagesToDelete)
            }
        } catch {
            print("Error dealing with message: \(error.localizedDescription)")
        }
    }
    
    private func addAIThinking() {
        let newMessage = Message(text: "", user: false)
        do {
            try realm.write {
                realm.add(newMessage, update: .error)
                refreshFlag.toggle()
            }
        } catch {
            print("Error dealing with message: \(error.localizedDescription)")
        }
    }
    
    private func removeAIThinkingMessage() {
        do {
            try realm.write {
                if let lastMessage = realm.objects(Message.self).sorted(byKeyPath: "timestamp", ascending: false).first {
                    if lastMessage.user == false && lastMessage.text == "" {
                        realm.delete(lastMessage)
                    }
                    refreshFlag.toggle()
                }
            }
        } catch let error {
            print("Error removing last message: \(error.localizedDescription)")
        }
    }
}

struct ScrollOffsetKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

struct MessageView_Previews: PreviewProvider {
    static var previews: some View {
        MessageView(userStats: UserStats())
    }
}
