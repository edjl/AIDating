import Foundation

// Define the structure of your message request
struct ChatRequest: Codable {
    var messages: [String]
}

// Define the structure of the response
struct ChatResponse: Codable {
    var response: String
}

class ChatAPI {
    
    static let baseURL = "https://ai-api-chat.onrender.com/chat-response" // Replace with your actual backend URL
    
    // Static async function to send messages to the backend
    static func sendMessage(message: String) async -> String? {
        
        // Prepare the request data
        let updatedMessages = [
            "For the following message, respond as if you are communicating on a dating app. Keep your response at max 30 characters.",
            message
        ]
        let chatRequest = ChatRequest(messages: updatedMessages)
        
        // Convert the request object to JSON data
        guard let jsonData = try? JSONEncoder().encode(chatRequest) else {
            print("Error: Unable to encode request data")
            return nil
        }
        
        // Create the URL and URLRequest
        guard let url = URL(string: baseURL) else {
            print("Error: Invalid URL")
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = jsonData
        
        // Perform the request asynchronously using async/await
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            
            // Decode the response JSON
            let chatResponse = try JSONDecoder().decode(ChatResponse.self, from: data)
            // Return the AI's response
            return chatResponse.response
        } catch {
            print("Error: \(error.localizedDescription)")
            return nil
        }
    }
}
