//
//  SignInViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import Foundation
import FirebaseAuth

class SignInViewModel: ObservableObject {
    @Published var email : String = "test@gmail.com"
    @Published var password : String = "Test@123"
    @Published var checkboxMarked : Bool = false
    
    
    func signIn() async throws {
//        guard !email.isEmpty && !password.isEmpty else { return }
        
        try await AuthenticationManager.shared.signIn(email: email, password: password)
    }
}
