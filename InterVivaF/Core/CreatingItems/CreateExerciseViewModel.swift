//
//  CreateExerciseViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 10/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct ExerciseQuestionAnswerModel: Equatable, Codable, Identifiable {
    var id: String?
    var question: String = ""
    var option1: String = ""
    var option2: String = ""
    var option3: String = ""
    var option4: String = ""
    var correctOption: String = "NA"
    
    enum CodingKeys: String, CodingKey {
        case id
        case question
        case option1
        case option2
        case option3
        case option4
        case correctOption = "correct_option"
    }
}

@MainActor
class CreateExerciseViewModel: ObservableObject {
    
    let db = Firestore.firestore()
    @Published var exerciseArr: [ExerciseQuestionAnswerModel] = [ExerciseQuestionAnswerModel()]
    
    func uploadExercise(exercise: ExerciseModel, questions: [ExerciseQuestionAnswerModel]) async {
        
        guard let id = exercise.id else { return }
        
        do {
            let ref = try await db.collection("exercises").document(id).setData(from: exercise, merge: true)
            
            for i in 0..<questions.count {
                guard let questionId = questions[i].id else { continue }
                
                let ref2 = try await db.collection("exercises").document(id).collection("questions").document(questionId).setData(from: questions[i], merge: true)
            }
            
            print("successfully uploaded exercise")
        } catch {
            print("error uploading exercises: \(error.localizedDescription)")
        }
        
    }
}
