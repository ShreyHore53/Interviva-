//
//  RecentItemService.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 28/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

@MainActor
class RecentItemService: ObservableObject {
    let db = Firestore.firestore()
    
    static let shared = RecentItemService()
    
    func addRecentStudySetToRecentArr(studySet: StudySetModel) async {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                .collection("recent_study_set").document(studySet.id)
            
            let snapshot = try await ref.getDocument()
            
            if !snapshot.exists {
                try await ref.setData(from: studySet, merge: true)
                print("document does not exist")
            } else {
                print("document already exist")
            }
            
        } catch {
            print("Error while adding exercise to recent: \(error.localizedDescription)")
        }
        
    }
    
    func fetchStudySetFromRecent() async -> [StudySetModel] {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                        .collection("recent_study_set")
            
            let snapshot = try await ref.getDocuments()
            
            var tempArr: [StudySetModel] = []
            
            for document in snapshot.documents {
                var fetchedStudySet = try document.data(as: StudySetModel.self)
                
                let flashcardSnapshotCount = try await db.collection("flashcards").whereField("study_set_id", isEqualTo: fetchedStudySet.id).getDocuments()
                
                let exerciseSnapshotCount = try await db.collection("exercises").whereField("study_set_id", isEqualTo: fetchedStudySet.id).getDocuments()
                
                fetchedStudySet.flashcardCount = flashcardSnapshotCount.count
                fetchedStudySet.exerciseCount = exerciseSnapshotCount.count
                
                tempArr.append(fetchedStudySet)
            }
            
            return tempArr
            
        } catch {
            print("Error while fetching flashcard from recent: \(error.localizedDescription)")
            return []
        }
    }
    
    func addRecentFlashcardToRecentArr(studySetId: String, flashcardId: String) async {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                        .collection("recent_study_set").document(studySetId)
            
            try await ref.setData([
                "recent_flashcard_ids": FieldValue.arrayUnion([flashcardId])
            ], merge: true)
        } catch {
            print("Error while adding flashcard to recent: \(error.localizedDescription)")
        }
        
    }
    
    func fetchFlashcardFromRecent(studySetId: String) async -> [FlashcardModel] {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                        .collection("recent_study_set").document(studySetId)
            
            let snapshot = try await ref.getDocument()
            let data = snapshot.data() ?? [:]
            
            var tempArr: [FlashcardModel] = []
            
            if let recentFlashcardIds = data["recent_flashcard_ids"] as? [String] {
                for ele in recentFlashcardIds {
                    if var flashcard = await getFlashcardFromFlashcardId(flashcardId: ele) {
                        let flashcardQuestionCount = try await db.collection("flashcards").document(flashcard.id ?? "").collection("questions").getDocuments()
                        flashcard.flashcardCount = flashcardQuestionCount.count
                        tempArr.append(flashcard)
                    }
                }
            }
            
            return tempArr
            
        } catch {
            print("Error while fetching flashcard from recent: \(error.localizedDescription)")
            return []
        }
    }
    
    func getFlashcardFromFlashcardId(flashcardId: String) async -> FlashcardModel? {
        let ref = db.collection("flashcards").document(flashcardId)
        
        do {
            let snapshot = try await ref.getDocument()
            let flashcard = try snapshot.data(as: FlashcardModel.self)
            return flashcard
        } catch {
            print("Error while getting flashcard from id: \(error.localizedDescription)")
            return nil
        }
    }
    
    func addRecentExerciseToRecentArr(studySetId: String, exerciseId: String) async {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                        .collection("recent_study_set").document(studySetId)
            
            try await ref.setData([
                "recent_exercise_ids": FieldValue.arrayUnion([exerciseId])
            ], merge: true)
        } catch {
            print("Error while adding exercise to recent: \(error.localizedDescription)")
        }
        
    }
    
    func fetchExerciseFromRecent(studySetId: String) async -> [ExerciseModel] {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            let ref = db.collection("users").document(currentUser.uid)
                        .collection("recent_study_set").document(studySetId)
            
            let snapshot = try await ref.getDocument()
            let data = snapshot.data() ?? [:]
            
            var tempArr: [ExerciseModel] = []
            
            if let recentFlashcardIds = data["recent_exercise_ids"] as? [String] {
                for ele in recentFlashcardIds {
                    if var exercise = await getExerciseFromExerciseId(exerciseId: ele) {
                        let exerciseQuestionCount = try await db.collection("exercises").document(exercise.id ?? "").collection("questions").getDocuments()
                        exercise.exerciseCount = exerciseQuestionCount.count
                        tempArr.append(exercise)
                    }
                }
            }
            
            return tempArr
            
        } catch {
            print("Error while fetching flashcard from recent: \(error.localizedDescription)")
            return []
        }
    }
    
    func getExerciseFromExerciseId(exerciseId: String) async -> ExerciseModel? {
        let ref = db.collection("exercises").document(exerciseId)
        
        do {
            let snapshot = try await ref.getDocument()
            let exercise = try snapshot.data(as: ExerciseModel.self)
            return exercise
        } catch {
            print("Error while getting exercise from id: \(error.localizedDescription)")
            return nil
        }
    }
    
}
