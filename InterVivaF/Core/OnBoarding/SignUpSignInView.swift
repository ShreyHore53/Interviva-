//
//  SignInSignUpView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 07/01/25.
//

import SwiftUI

struct SignUpSignInView: View {
    
    @Binding var showSignUpSignInView : Bool
    
    var body: some View {
        
        NavigationStack {
            VStack {
                
                Spacer()
                
                Image("Vector")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 200)
                
                Spacer()

                HStack {
                    BottomButton(
                        text: "Sign up", width: 52,
                        height: 18, textColor: .green,
                        backgroundColor: .white, outlineColor: .green,
                        outlineWidth: 2, destination: SignUpView(showSignUpSignInView: $showSignUpSignInView))
                    
                    Spacer()
                    
                    BottomButton(
                        text: "Sign in", width: 55,
                        height: 20, textColor: .white,
                        backgroundColor: .green, outlineColor: .white,
                        outlineWidth: 2, destination: SignInView(showSignUpSignInView: $showSignUpSignInView))
                }
                .padding(.horizontal, 15)
                .frame(maxWidth: .infinity)
            }
            .padding(10)
        }
    }
}

#Preview {
    NavigationStack {
        SignUpSignInView(showSignUpSignInView: .constant(false))
    }
}
