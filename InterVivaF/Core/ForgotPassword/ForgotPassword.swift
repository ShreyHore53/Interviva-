//
//  ForgotPassword.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct ForgotPassword: View {
    
    @State var email : String = ""
    
    var body: some View {
        VStack {
            
            Spacer()
            
            VStack(alignment: .leading) {
                Text("Forgot Your Password? 🔑")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 1)
                
                
                Text("Enter your registered email address and we'll send you a code to reset your password")
                    .font(.callout)
                    .fontWeight(.light)
                    .foregroundStyle(.black.opacity(0.6))
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 10)
            
            VStack(alignment: .leading) {
                Text("Your Registered Email")
                    .font(.headline)
                
                TextField("Email....", text: $email)
                    .padding(16)
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.bottom, 10)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.never)
            }
            .padding(.top, 30)
            .padding(.horizontal)
            
            Spacer()
            
            BottomButton(
                text: "Continue", width: 140,
                height: 20, textColor: .white,
                backgroundColor: .green, outlineColor: .white,
                outlineWidth: 0, destination: Text("setup user 2")
            )
        }
    }
}

#Preview {
    ForgotPassword()
}
