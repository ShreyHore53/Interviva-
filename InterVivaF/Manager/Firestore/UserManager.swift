//
//  UserManager.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 13/01/25.
//

import Foundation
import FirebaseFirestore

struct DBUser : Codable {
    let userId : String
    let name : String?
    let age : Int?
    let goals : [String]?
    let currentQualificationState : String?
    let university : String?
    let degree : String?
    let subjects : [String]?
    let currentYear : String?
    let studyRemainder : String?
    let reference : [String]?
    let admin: Bool
    
    enum CodingKeys : String, CodingKey {
        case userId = "user_id"
        case name = "name"
        case age = "age"
        case goals = "goals"
        case currentQualificationState = "current_qualification_state"
        case university = "university"
        case degree = "degree"
        case subjects = "subjects"
        case currentYear = "current_year"
        case studyRemainder = "study_remainder"
        case reference = "reference"
        case admin = "admin"
    }
}


class UserManager {
    
    static let shared = UserManager()
    
    private init() { }
    
    let db = Firestore.firestore()
    
    func userCollection() -> CollectionReference {
        return db.collection("users")
    }
    
    func userDocument(userId : String) -> DocumentReference {
        return userCollection().document(userId)
    }
    
}
