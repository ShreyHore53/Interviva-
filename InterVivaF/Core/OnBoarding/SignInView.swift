//
//  SignIn.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct SignInView: View {

    @Binding var showSignUpSignInView : Bool
    @StateObject var viewModel = SignInViewModel()
    @State var alert : Bool = false
    @State var alertMessage : String = ""

    var body: some View {
        
            VStack(alignment: .leading) {
                Text("Welcome Back! 👋")
                    .font(.title)
                    .fontWeight(.semibold)
                    .padding(.bottom, -10)

                Text("Access your personalized study plans and conrtinue learning.")
                .font(.callout)
                .fontWeight(.light)
                .foregroundStyle(.black.opacity(0.8))
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 60)

                Text("Email")
                    .fontWeight(.semibold)

                TextField("Email", text: $viewModel.email)
                    .padding(16)
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.bottom, 10)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)

                Text("Password")
                    .fontWeight(.semibold)

                SecureField("Password", text: $viewModel.password)
                    .padding(16)
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.bottom, 10)

                HStack {
                    Image(
                        systemName: viewModel.checkboxMarked
                            ? "checkmark.square.fill" : "square"
                    )
                    .font(.title2)
                    .foregroundStyle(.green)
                    .onTapGesture {
                        viewModel.checkboxMarked.toggle()
                    }

                    Text("Remember me")
                    
                    Spacer()

                    NavigationLink(
                        "Forgot Password?",
                        destination: {

                        }
                    )
                    .foregroundStyle(.green)
                    .fontWeight(.medium)
                }
                .padding(.bottom, 30)
                
                Spacer()
                
                Button(action: {
                    Task {
                        do {
                            try await viewModel.signIn()
                            showSignUpSignInView = false
                        } catch {
                            alertMessage = error.localizedDescription
                            alert = true
                            print(error.localizedDescription)
                        }
                    }
                }, label: {
                    Text("Sign in")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 140)
                        .padding(.vertical)
                        .background(.green)
                        .cornerRadius(30)
                })
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .alert("Error", isPresented: $alert) {
                
            } message: {
                Text(alertMessage)
            }

        }
}

#Preview {
    SignInView(showSignUpSignInView: .constant(false))
}
