//
//  SignUp.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct SignUpView: View {

    @Binding var showSignUpSignInView : Bool
    @StateObject var viewModel = SignUpViewModel()
    @State var alert : Bool = false
    @State var alertMessage : String = ""
    @State var navigateToNextPage : Bool = false

    var body: some View {
        
            VStack(alignment: .leading) {
                Text("Join InterViva Today ✨")
                    .font(.title)
                    .fontWeight(.semibold)
                    .padding(.bottom, -10)

                Text("Get personalized study plans and more. Sign up with your email to get started.")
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
                    .autocorrectionDisabled(true)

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

                    Text("I agree to InterViva")

                    NavigationLink(
                        "Terms & Conditions",
                        destination: {

                        }
                    )
                    .foregroundStyle(.green)
                    .fontWeight(.medium)
                }
                .padding(.bottom, 30)

                HStack {
                    Text("Already have an account?")

                    NavigationLink("Sign in") {
                        SignInView(showSignUpSignInView: $showSignUpSignInView)
                    }
                    .foregroundStyle(.green)
                }
                .frame(maxWidth: .infinity)
                
                Spacer()
                
                VStack {
                    Button(action: {
                        Task {
                            do {
                                let authDataResult = try await viewModel.signUp()
                                navigateToNextPage = true
                            } catch {
                                alertMessage = error.localizedDescription
                                alert = true
                                print(error.localizedDescription)
                            }
                        }
                    }, label: {
                        Text("Sign up")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 140)
                            .padding(.vertical)
                            .background(.green)
                            .cornerRadius(30)
                    })
                    .frame(maxWidth: .infinity)
                    
                    NavigationLink(destination: SetupUser1(showSignUpSignInView: $showSignUpSignInView), isActive: $navigateToNextPage) {
                        EmptyView()
                    }
                }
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
    SignUpView(showSignUpSignInView: .constant(false))
}
