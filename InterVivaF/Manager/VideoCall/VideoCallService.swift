//
//  VideoCallService.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 12/02/25.
//

import Foundation
import FirebaseFirestore


class VideoCallService {
    static let shared = VideoCallService()
    private init() { }
    
    let db = Firestore.firestore()
    
    func fetchActiveCall(for subjectId: String) async throws -> CallModel? {
        let querySnapshot = try await db.collection("calls")
            .whereField("subject_id", isEqualTo: subjectId)
            .limit(to: 10)
            .getDocuments()
        
        for document in querySnapshot.documents {
            let data = document.data()
            let userIds = data["user_ids"] as? [String] ?? []
            
            if userIds.count < 2 {
                return CallModel(
                    id: document.documentID,
                    subjectId: data["subject_id"] as? String ?? "",
                    userIds: userIds
                )
            }
        }
        
        return nil
    }
    
    
    func createCall(for subjectId: String, userId: String) async throws -> String {
        let callId = UUID().uuidString
        
        try await db.collection("calls").document(callId).setData([
            "id": callId,
            "subject_id": subjectId,
            "user_ids": [userId]
        ])
        
        return callId
    }
    
    func joinCall(call: CallModel, userId: String) async throws {
        let callRef = db.collection("calls").document(call.id)
            
        try await callRef.updateData([
            "user_ids": FieldValue.arrayUnion([userId])
        ])
    }
    
    func deleteCall(callId: String) async throws {
        try await db.collection("calls").document(callId).delete()
    }
    
    func uploadSubject(subject: SubjectModel) async throws {
        try await db.collection("all_subjects").document(subject.id).setData(from: subject, merge: true)
    }
}
