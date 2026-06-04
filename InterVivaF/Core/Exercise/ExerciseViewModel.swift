//
//  ExerciseViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 14/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

@MainActor
class ExerciseViewModel: ObservableObject {
    
    @Published var questionArr: [ExerciseQuestionAnswerModel] = []
    
    let db = Firestore.firestore()
    
    func fetchExercises(exerciseId: String) async {
        
        var generated: [ExerciseQuestionAnswerModel] = []
        
        do {
            let snapshot = try await db.collection("exercises").document(exerciseId).collection("questions").getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let question = data["question"] as? String,
                   let option1 = data["option1"] as? String,
                   let option2 = data["option2"] as? String,
                   let option3 = data["option3"] as? String,
                   let option4 = data["option4"] as? String,
                   let correctOption = data["correct_option"] as? String {
                    
                    let exerciseQuestionAnswerModel = ExerciseQuestionAnswerModel(
                        id: id,
                        question: question,
                        option1: option1,
                        option2: option2,
                        option3: option3,
                        option4: option4,
                        correctOption: correctOption
                    )
                    
                    generated.append(exerciseQuestionAnswerModel)
                    
                }
                   
            }
            
            questionArr = generated
            
        } catch {
            print("Error fetching Exercise: \(error.localizedDescription)")
        }
        
        
    }
}
