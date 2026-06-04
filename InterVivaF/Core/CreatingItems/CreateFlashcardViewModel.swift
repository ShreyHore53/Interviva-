//
//  CreateFlashcardViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 10/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct FlashcardQuestionAnswerModel: Identifiable, Equatable, Codable {
    var id: String?
    var question: String = ""
    var answer: String = ""
    var isFlipped: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case id
        case question
        case answer
        case isFlipped = "is_flipped"
    }
}

@MainActor
class CreateFlashcardViewModel: ObservableObject {
    @Published var questionAnswerArr: [FlashcardQuestionAnswerModel] = [FlashcardQuestionAnswerModel()]
    
    let db = Firestore.firestore()
    
    func uploadFlashcard(flashcard: FlashcardModel, questions: [FlashcardQuestionAnswerModel]) async {
        
        guard let id = flashcard.id else { return }
        
        do {
            let ref = try await db.collection("flashcards").document(id).setData(from: flashcard, merge: true)
            print("flashcard uploaded successfully")
            
            for i in 0..<questions.count {
                
                guard let questionId = questions[i].id else { continue }
                
                let ref2 = try await db.collection("flashcards").document(id).collection("questions").document(questionId).setData(from: questions[i], merge: true)
            }
        } catch {
            print("error uploading flashcard: \(error.localizedDescription)")
        }
        
    }
}
