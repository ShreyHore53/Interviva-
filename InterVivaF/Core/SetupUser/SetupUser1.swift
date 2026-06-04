//
//  SetupUser1.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct SetupUser1: View {

    @Binding var showSignUpSignInView : Bool
    @State var name: String = ""
    @State var currentUser : AuthDataResultModel? = nil
    @State var navigateToNextPage : Bool = false

    var body: some View {
        NavigationStack {
            VStack {
                
                Spacer()
                
                Group {
                    Text("What's your name?")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.bottom, 1)
                    
                    Text("We'd love to know what to call you.")
                        .font(.callout)
                        .fontWeight(.light)
                        .foregroundStyle(.black.opacity(0.6))
                        .padding(.horizontal, 5)
                }
                .multilineTextAlignment(.center)
                
                TextField("Name", text: $name)
                    .multilineTextAlignment(.center)
                    .font(.system(size: 30))
                    .fontWeight(.bold)
                    .padding(20)
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(20)
                    .autocorrectionDisabled(true)
                
                Spacer()
                
                VStack {
                    Button {
                        if let currentUser {
                            Task {
                                do {
                                    try await UserManager.shared.userDocument(userId: currentUser.uid).setData([
                                        "user_id" : currentUser.uid,
                                        "name" : name,
                                        "admin": false
                                    ], merge: true)
                                    navigateToNextPage = true
                                } catch {
                                    print(error.localizedDescription)
                                }
                            }
                        }
                    } label: {
                        Text("Continue")
                            .padding(.horizontal, 140)
                            .padding(.vertical)
                            .background(name.count < 3 ? .green.opacity(0.4) : .green)
                            .foregroundStyle(.white)
                            .font(.headline)
                            .cornerRadius(40)
                    }
                    .disabled(name.count < 3)
                    
                    NavigationLink(destination: SetupUser2(showSignUpSignInView: $showSignUpSignInView), isActive: $navigateToNextPage) {
                        EmptyView()
                    }
                }
            }
            .onAppear() {
                Task {
                    let getCurrentUser = try AuthenticationManager.shared.getCurrentUser()
                    currentUser = getCurrentUser
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SetupUser1(showSignUpSignInView: .constant(false))
    }
}
