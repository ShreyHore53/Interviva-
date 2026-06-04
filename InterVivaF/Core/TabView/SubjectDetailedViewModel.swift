//
//  SubjectDetailedViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 10/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

@MainActor
class SubjectDetailedViewModel: ObservableObject {
    @Published var flashcardArr: [FlashcardModel] = []
    @Published var exerciseArr: [ExerciseModel] = []
    
    @Published var recentFlashcardArr: [FlashcardModel] = []
    @Published var recentExerciseArr: [ExerciseModel] = []
    
    let db = Firestore.firestore()
    
    func flashcardCollection() -> CollectionReference {
        return db.collection("flashcards")
    }
    
    func exerciseCollection() -> CollectionReference {
        return db.collection("exercises")
    }
    
    func fetchFlashcards(studySetId: String) async {    // fetching flashcard of particular id
        
        var tempArr: [FlashcardModel] = []
        
        do {
            let snapshot = try await flashcardCollection().whereField("study_set_id", isEqualTo: studySetId).getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let flashcardCount = data["flashcard_count"] as? Int,
                   let flashcardTitle = data["flashcard_title"] as? String,
                   let flashcardTopic = data["flashcard_topic"] as? String,
                   let subject = data["subject"] as? String,
                   let totalViewed = data["total_viewed"] as? Int,
                   let studySetId = data["study_set_id"] as? String {
                    
                    let flashcardSnapshot = try await flashcardCollection().document(id).collection("questions").getDocuments()
                    
                    let flashcardModel = FlashcardModel(
                        id: id,
                        flashcardTitle: flashcardTitle,
                        flashcardTopic: flashcardTopic,
                        subject: subject,
                        flashcardCount: flashcardSnapshot.count,
                        totalViewed: totalViewed,
                        studySetId: studySetId
                    )
                 
                    tempArr.append(flashcardModel)
                }
                
            }
            
            flashcardArr = tempArr
            
        } catch {
            print("Error fetching flashcards: \(error.localizedDescription)")
        }
    }
    
    func fetchExercise(studySetId: String) async {
        
        var tempArr: [ExerciseModel] = []
        
        do {
            let snapshot = try await exerciseCollection().whereField("study_set_id", isEqualTo: studySetId).getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let exerciseCount = data["exercise_count"] as? Int,
                   let exerciseTitle = data["exercise_title"] as? String,
                   let exerciseTopic = data["exercise_topic"] as? String,
                   let studySetId = data["study_set_id"] as? String,
                   let subject = data["subject"] as? String,
                   let totalViewed = data["total_viewed"] as? Int {
                    
                    let exerciseSnapshot = try await exerciseCollection().document(id).collection("questions").getDocuments()
                    
                    let exerciseListModel = ExerciseModel(
                        id: id,
                        exerciseTitle: exerciseTitle,
                        exerciseTopic: exerciseTopic,
                        subject: subject,
                        exerciseCount: exerciseSnapshot.count,
                        totalViewed: totalViewed,
                        studySetId: studySetId
                    )
                    
                    tempArr.append(exerciseListModel)
                }
                
            }
            
            exerciseArr = tempArr
        } catch {
            print("Error fetching exercise: \(error.localizedDescription)")
        }
        
    }
    
    func uploadStudySetToRecentStudySet(studySet: StudySetModel) async {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            
            let ref = db.collection("users").document(currentUser.uid)
        } catch {
            print("Error while uploading study set to recent study set: \(error.localizedDescription)")
        }
    }
    
    func incrementViewCount(studySetId: String) async {
        do {
            let ref = db.collection("study_set").document(studySetId)
            try await ref.updateData([
                "total_viewed": FieldValue.increment(Int64(1))
            ])
            print("Incremented the count")
        } catch {
            print("Error while incrementing the count: \(error.localizedDescription)")
        }
    }
}
