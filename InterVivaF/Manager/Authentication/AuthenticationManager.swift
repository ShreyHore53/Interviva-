//
//  AuthenticationManager.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import Foundation
import FirebaseAuth

struct AuthDataResultModel {
    let uid : String
    let email : String?
    let isAnonymous : Bool?
    let photoUrl : String?
    
    init(uid: String, email: String? = nil, isAnonymous: Bool? = nil, photoUrl: String? = nil) {
        self.uid = uid
        self.email = email
        self.isAnonymous = isAnonymous
        self.photoUrl = photoUrl
    }
    
    init(user : User) {
        self.uid = user.uid
        self.email = user.email
        self.isAnonymous = user.isAnonymous
        self.photoUrl = user.photoURL?.absoluteString
    }
}

class AuthenticationManager {
    
    static let shared = AuthenticationManager()
    
    private init() { }
    
    func signUp(email: String, password: String) async throws -> AuthDataResultModel {
        let authDataResult = try await Auth.auth().createUser(withEmail: email, password: password)
        return AuthDataResultModel(user: authDataResult.user)
    }
    
    func signIn(email: String, password: String) async throws -> AuthDataResultModel {
        let authDataResult = try await Auth.auth().signIn(withEmail: email, password: password)
        return AuthDataResultModel(user: authDataResult.user)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    func getCurrentUser() throws -> AuthDataResultModel {
        guard let currentUser = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }
        
        return AuthDataResultModel(user: currentUser)
    }
}
