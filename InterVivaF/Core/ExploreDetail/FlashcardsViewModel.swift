//
//  FlashcardsViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct FlashcardModel: Identifiable ,Codable {
    var id: String?
    var flashcardTitle: String
    var flashcardTopic: String
    var subject: String
    var flashcardCount: Int
    var totalViewed: Int
    var studySetId: String
    
    enum CodingKeys: String ,CodingKey {
        case id
        case flashcardTitle = "flashcard_title"
        case flashcardTopic = "flashcard_topic"
        case subject
        case flashcardCount = "flashcard_count"
        case totalViewed = "total_viewed"
        case studySetId = "study_set_id"
    }
}

@MainActor
class FlashcardsViewModel: ObservableObject {
    @Published var flashcardArr: [FlashcardModel] = []
    
    let db = Firestore.firestore()
    
    func fetchFlashcards() async {
        
        var tempArr: [FlashcardModel] = []
        
        do {
            let snapshot = try await db.collection("flashcards").getDocuments()
            
            for document in snapshot.documents {
                
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let flashcardTitle = data["flashcard_title"] as? String,
                   let flashcardTopic = data["flashcard_topic"] as? String,
                   let subject = data["subject"] as? String,
                   let flashcardCount = data["flashcard_count"] as? Int,
                   let totalViewed = data["total_viewed"] as? Int,
                   let studySetId = data["study_set_id"] as? String {
                    
                    let flashcardQuestionSnapshot = try await db.collection("flashcards").document(id).collection("questions").getDocuments()
                    
                    let flashcardModel = FlashcardModel(
                        id: id,
                        flashcardTitle: flashcardTitle,
                        flashcardTopic: flashcardTopic,
                        subject: subject,
                        flashcardCount: flashcardQuestionSnapshot.count,
                        totalViewed: totalViewed,
                        studySetId: studySetId
                    )
                    
                    tempArr.append(flashcardModel)
                    
                }
                
            }
            
            self.flashcardArr = tempArr
            
        } catch {
            print("Error fetching flashcards: \(error.localizedDescription)")
        }
        
    }
    
    
    func providesFlashcardQuestionAnswerModel(flashcardId: String) async -> FlashcardQuestionAnswerModel? {
        
        do {
            let snapshot = try await db.collection("flashcards").document(flashcardId).collection("questions").getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let question = data["question"] as? String,
                   let answer = data["answer"] as? String,
                   let isFlipped = data["is_flipped"] as? Bool {
                    
                    let flashcardQuestionAnswerModel = FlashcardQuestionAnswerModel(
                        id: id,
                        question: question,
                        answer: answer,
                        isFlipped: isFlipped
                    )
                    
                    return flashcardQuestionAnswerModel
                }
            }
            
            
        } catch {
            print("error while fetching flashcard: \(error.localizedDescription)")
        }
        
        return nil
    }
}
