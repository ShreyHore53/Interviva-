//
//  FlashcardViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 10/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

@MainActor
class FlashcardViewModel: ObservableObject {
    @Published var tempData: [FlashcardQuestionAnswerModel] = []
    
    let db = Firestore.firestore()
    
    func fetchFlashcards(flashcardId: String) async {
        var generated: [FlashcardQuestionAnswerModel] = []
        
        do {
            let snapshot = try await db.collection("flashcards").document(flashcardId).collection("questions").getDocuments()
            
            for document in snapshot.documents {
                var data = document.data()
                
                if let id = data["id"] as? String,
                   let question = data["question"] as? String,
                   let answer = data["answer"] as? String,
                   let isFlipped = data["is_flipped"] as? Bool {
                    
                    var flashcardQuestionAnswerModel = FlashcardQuestionAnswerModel(
                        id: id,
                        question: question,
                        answer: answer,
                        isFlipped: isFlipped
                    )
                    
                    generated.append(flashcardQuestionAnswerModel)
                }
            }
            
            tempData = generated
            
        } catch {
            print("Error while fetching flashcards: \(error.localizedDescription)")
        }
        
        
        
    }
}
