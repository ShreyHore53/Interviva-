//
//  SignUpViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import Foundation

class SignUpViewModel: ObservableObject {
    @Published var email : String = "test@gmail.com"
    @Published var password : String = "Test@123"
    @Published var checkboxMarked : Bool = false
    
    
    func signUp() async throws -> AuthDataResultModel {
//        guard !email.isEmpty && !password.isEmpty else { return }
        
        let authDataResult = try await AuthenticationManager.shared.signUp(email: email, password: password)
        return authDataResult
    }
}
