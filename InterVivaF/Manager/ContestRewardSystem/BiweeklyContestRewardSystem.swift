//
//  BiweeklyContestRewardSystem.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/05/25.
//

import Foundation
import Firebase
import FirebaseFirestore


@MainActor
class BiweeklyContestRewardSystem {
    static let shared = BiweeklyContestRewardSystem()
    let db = Firestore.firestore()
    
    func calculateNumberOfCorrectAnswers() async {
        do {
            let ref = db.collection("biweekly_contest_submission")
            let snapshot = try await ref.getDocuments()
            
            for document in snapshot.documents {
                let docID = document.documentID
                let data = document.data()
                
                guard let submittedBy = data["submitted_by"] as? String else { continue }
                    
                var userScore = 0
                    
                let submittedResponseCollection = ref.document(docID).collection("submitted_response")
                    let submitteResponseSnapshot = try await submittedResponseCollection.getDocuments()
                    for submittedResponseDocument in submitteResponseSnapshot.documents {
                        let fetchedData: ContestQuestionAndSelectedOptionModel = try submittedResponseDocument.data(as: ContestQuestionAndSelectedOptionModel.self)
                        
                        if fetchedData.selectedOption == fetchedData.correctAnswer {
                            userScore += 1
                        }
                    }
                    
                    await storeCalculatedResultToDatabase(userId: submittedBy, score: userScore)
            }
            
        } catch {
            print("Error while calculating correct answers")
        }
    }
    
    private func storeCalculatedResultToDatabase(userId: String, score: Int) async {
        let ref = db.collection("biweekly_contest_calculated_answer")
        do {
            try await ref.document(userId).setData([
                "submitted_by": userId,
                "score": score
            ], merge: true)
        } catch {
            print("Error while storing calculated result to database: \(error.localizedDescription)")
        }
    }
    
    func sortOnTheBasisOfScore() async {
        let ref = db.collection("biweekly_contest_calculated_answer")
                    .order(by: "score", descending: true)
        var position = 1
        var lastPositionScore: Int? = nil
        
        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                let data = document.data()
                
                if let submittedBy = data["submitted_by"] as? String,
                   let score = data["score"] as? Int {
                    
                    if let last = lastPositionScore, last > score {
                        position += 1
                    }
                    
                    lastPositionScore = score
                    
                    await distributeCoinsToTheUsers(submittedBy: submittedBy, position: position)
                    
                }
            }
        } catch {
            print("Error while sorting calculated result: \(error.localizedDescription)")
        }
    }
    
    
    private func distributeCoinsToTheUsers(submittedBy: String, position: Int) async {
        do {
            let ref = db.collection("users")
            try await ref.document(submittedBy).setData([
                "coins": FieldValue.increment(Int64(coinCalculator(position: position)))
            ], merge: true)
        } catch {
            print("Failed to distribute coins: \(error.localizedDescription)")
        }
    }
    
    private func coinCalculator(position: Int) -> Int {
        switch position {
        case 1: return 7000
        case 2: return 4000
        case 3: return 1500
        case 4...50: return 800
        case 51...100: return 400
        case 101...200: return 80
        default: return 0
        }
    }
    
    func deleteCalculatedAnswersFromDatabase() async {
        let ref = db.collection("biweekly_contest_calculated_answer")
        
        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }
        } catch {
            print("Error while deleting calculated answers from db: \(error.localizedDescription)")
        }
    }
}
