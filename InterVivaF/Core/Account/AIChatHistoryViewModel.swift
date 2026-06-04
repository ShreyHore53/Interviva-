//
//  AIChatHistoryViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/05/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct ChatHistoryModel: Identifiable, Codable {
    let id: String
    let createdAt: Date
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case createdAt = "created_at"
    }
}

@MainActor
class AIChatHistoryViewModel: ObservableObject {
    @Published var arr: [ChatHistoryModel] = []
    @Published var isLoading: Bool = false
    let db = Firestore.firestore()
    
    func fetchAllTheChatHistory() async {
        isLoading = true
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                .collection("ai_chatbot_history")
                .order(by: "created_at", descending: true)
            
            let snapshot = try await ref.getDocuments()
            var tempArr: [ChatHistoryModel] = []
            for document in snapshot.documents {
                tempArr.append(try document.data(as: ChatHistoryModel.self))
            }
            
            arr = tempArr
            isLoading = false
        } catch {
            print("Error while fetching chat history: \(error.localizedDescription)")
            isLoading = false
        }
    }
}
