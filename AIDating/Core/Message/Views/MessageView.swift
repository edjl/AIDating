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
                        }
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
                    handleMessagesChange(proxy: proxy, newCount: newCount)
#if DEBUG
                    print("Last: \(messages.last!.text)")
#endif
                }
                .onChange(of: userStats.selectedName) { _ in
                    if let last = messages.last {
                        withAnimation {
                            proxy.scrollTo(last.id)
                        }
                    }
                }
                .onAppear() {
                    removeAIThinkingMessage()
                    aiThinking = false
                    messageCount = messages.count
                    if let last = messages.last {
                        withAnimation {
                            proxy.scrollTo(last.id)
                        }
                    }
                }
            }
            .onTapGesture {
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            }

            MessageBottomBar(messages: .constant(messages), refreshFlag: $refreshFlag)
        }
    }
    
    
    private func handleMessagesChange(proxy: ScrollViewProxy, newCount: Int) {
        if let last = messages.last {
            while messages.count > 50 {
                removeEarliest()
            }
            if !aiThinking && last.user && latestId != last.id {
                latestId = last.id
                aiThinking = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    addAIThinking()
                }
                let randDelay = Double.random(in: 5...10)
                DispatchQueue.main.asyncAfter(deadline: .now() + randDelay) {
                    if let lastMessage = realm.objects(Message.self).sorted(byKeyPath: "timestamp", ascending: false).first {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + randDelay + 0.8) {
                    aiThinking = false
                    removeAIThinkingMessage()
                }
            }
            withAnimation {
                proxy.scrollTo(last.id, anchor: .bottom)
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
#if DEBUG
            print("Error dealing with message: \(error.localizedDescription)")
#endif
        }
    }
    private func addAIThinking() {
        let newMessage = Message(text: "", user: false)
        do {
            try realm.write {
                realm.add(newMessage, update: .error)
            }
        } catch {
#if DEBUG
            print("Error dealing with message: \(error.localizedDescription)")
#endif
        }
    }
    private func removeAIThinkingMessage() {
        do {
            try realm.write {
                if let lastMessage = realm.objects(Message.self).sorted(byKeyPath: "timestamp", ascending: false).first {
                    if lastMessage.user == false && lastMessage.text == "" {
                        realm.delete(lastMessage)
                    }
                }
            }
        } catch let error {
#if DEBUG
            print("Error removing last message: \(error.localizedDescription)")
#endif
        }
    }
    
}




struct MessageView_Previews: PreviewProvider {
    static var previews: some View {
        MessageView(userStats: UserStats())
    }
}
