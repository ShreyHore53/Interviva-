//
//  ExercisesViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct ExerciseModel: Identifiable, Codable {
    var id: String?
    var exerciseTitle: String
    var exerciseTopic: String
    var subject: String
    var exerciseCount: Int
    var totalViewed: Int
    var studySetId: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case exerciseTitle = "exercise_title"
        case exerciseTopic = "exercise_topic"
        case subject
        case exerciseCount = "exercise_count"
        case totalViewed = "total_viewed"
        case studySetId = "study_set_id"
    }
}

@MainActor
class ExercisesViewModel: ObservableObject {
    @Published var exerciseArr: [ExerciseModel] = []
    
    let db = Firestore.firestore()
    
    func fetchExercises() async {
        
        var tempArr: [ExerciseModel] = []
        
        do {
            let snapshot = try await db.collection("exercises").getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let exerciseTitle = data["exercise_title"] as? String,
                   let exerciseTopic = data["exercise_topic"] as? String,
                   let subject = data["subject"] as? String,
                   let exerciseCount = data["exercise_count"] as? Int,
                   let totalViewed = data["total_viewed"] as? Int,
                   let studySetId = data["study_set_id"] as? String {
                    
                    let exerciseQuestionSnapshot = try await db.collection("exercises").document(id).collection("questions").getDocuments()
                    
                    let exerciseModel = ExerciseModel(
                        id: id,
                        exerciseTitle: exerciseTitle,
                        exerciseTopic: exerciseTopic,
                        subject: subject,
                        exerciseCount: exerciseQuestionSnapshot.count,
                        totalViewed: totalViewed,
                        studySetId: studySetId
                    )
                    
                    tempArr.append(exerciseModel)
                        
                    }
            }
            
            self.exerciseArr = tempArr
        } catch {
            print("Error fetching exercises: \(error.localizedDescription)")
        }
        
    }
}
