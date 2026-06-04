//
//  AddStudySetViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 09/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore



@MainActor
class AddStudySetViewModel: ObservableObject {
    @Published var currentUser: AuthDataResultModel? = nil
    
    let db = Firestore.firestore()
    
    func studySetCollection() -> CollectionReference {
        return db.collection("study_set")
    }
    
    func addStudySetToPublic(_ studySet: StudySetModel) async throws {
        let id = studySet.id
        try await studySetCollection().document(id).setData(from: studySet, merge: true)
    }
    
    func addStudySetToPrivate(_ studySet: StudySetModel) async throws {
        let currentUser = try AuthenticationManager.shared.getCurrentUser()
        let ref = db.collection("users").document(currentUser.uid).collection("library")
        
        try await ref.document(studySet.id).setData(from: studySet, merge: true)
    }
    
    func getCurrentUser() async {
        do {
            currentUser = try await AuthenticationManager.shared.getCurrentUser()
        } catch {
            print("Error while getting current user")
        }
    }
}
