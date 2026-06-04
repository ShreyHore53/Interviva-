//
//  StudySetViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import SwiftUI
import Foundation
import Firebase
import FirebaseFirestore

struct StudySetModel: Identifiable, Codable, Equatable {
    var id: String
    var subjectTitle: String
    var flashcardCount: Int
    var exerciseCount: Int
    var accentColor: CustomEnumForColor
    var caseType: CaseType
    var visiblity: VisiblityType
    var totalViewed: Int
    var showProgress: Bool
    var progress: Double
    var subject: String
    var recentFlashcardIds: [String] = []
    var recentExerciseIds: [String] = []
    var createdBy: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case subjectTitle = "subject_title"
        case flashcardCount = "flashcard_count"
        case exerciseCount = "exercise_count"
        case accentColor = "accent_color"
        case caseType = "case_type"
        case visiblity = "visiblity"
        case totalViewed = "total_viewed"
        case showProgress = "show_progress"
        case progress = "progress"
        case subject = "subject"
        case recentFlashcardIds = "recent_flashcard_ids"
        case recentExerciseIds = "recent_exercise_ids"
        case createdBy = "created_by"
    }
}

@MainActor
class StudySetViewModel: ObservableObject {
    @Published var studySetArr: [StudySetModel] = []
    
    let db = Firestore.firestore()
    
    func fetchStudySets() async {
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            
            let snapshot = try await db.collection("study_set").getDocuments()
            
            var tempArr: [StudySetModel] = []
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let subjectTitle = data["subject_title"] as? String,
                   let flashcardCount = data["flashcard_count"] as? Int,
                   let exerciseCount = data["exercise_count"] as? Int,
                   let caseTypeString = data["case_type"] as? String,
                   let caseType = CaseType(rawValue: caseTypeString),
                   let visibilityString = data["visiblity"] as? String,
                   let visiblity = VisiblityType(rawValue: visibilityString),
                   let accentColorString = data["accent_color"] as? String,
                   let accentColor = CustomEnumForColor(rawValue: accentColorString),
                   let totalViewed = data["total_viewed"] as? Int,
                   let showProgress = data["show_progress"] as? Bool,
                   let progress = data["progress"] as? Double,
                   let subject = data["subject"] as? String,
                   let createdBy = data["created_by"] as? String {
                    
                    let flashcardSnapshot = try await db.collection("flashcards").whereField("study_set_id", isEqualTo: id).getDocuments()
                    
                    let exerciseSnapshot = try await db.collection("exercises").whereField("study_set_id", isEqualTo: id).getDocuments()
                    
                    let studySetModel = StudySetModel(
                        id: id,
                        subjectTitle: subjectTitle,
                        flashcardCount: flashcardSnapshot.count,
                        exerciseCount: exerciseSnapshot.count,
                        accentColor: accentColor,
                        caseType: currentUser.uid == createdBy ? .byYou : .community,
                        visiblity: visiblity,
                        totalViewed: totalViewed,
                        showProgress: showProgress,
                        progress: progress,
                        subject: subject,
                        createdBy: createdBy
                    )
                    
                    tempArr.append(studySetModel)
                    
                }
            }
            
            self.studySetArr = tempArr
            
        } catch {
            print("error loading study sets :\(error.localizedDescription)")
        }
        
            
    }
}
