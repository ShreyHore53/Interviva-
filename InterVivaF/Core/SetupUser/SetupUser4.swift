//
//  SetupUser4.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct SetupUser4: View {
    
    @Binding var showSignUpSignInView : Bool
    @State var selectedOption : String? = nil
    @State var currentUser : AuthDataResultModel? = nil
    @State var navigateToNextPage : Bool = false
    
    let options = [
        "School",
        "College/University",
        "Online Courses",
        "Other"
    ]
    
    var body: some View {
        VStack {
            
            Spacer()
            
            Group {
                Text("Now are you in...")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 1)

                Text("Choose the option that best describes your current education level.")
                    .font(.callout)
                    .fontWeight(.light)
                    .foregroundStyle(.black.opacity(0.6))
                    .padding(.bottom, 20)
                    .padding(.horizontal, 5)
            }
            .multilineTextAlignment(.center)
            
            VStack(alignment: .leading, spacing: 12) {
                ForEach(0..<options.count) { i in
                    HStack {
                        Text(options[i])
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .frame(height: 55)
                        
                        if selectedOption == options[i] {
                            Image(systemName: "checkmark")
                                .font(.headline)
                                .foregroundStyle(.green)
                        }
                    }
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 7)
                            .stroke(lineWidth: 2.5)
                            .foregroundStyle(selectedOption == options[i] ? .green : .gray.opacity(0.07))
                    )
                    .background(.black.opacity(0.001))
                    .onTapGesture {
                        selectedOption = options[i]
                    }
                }
            }
            .padding()
            
            Spacer()
            
            VStack {
                Button {
                    if let currentUser {
                        Task {
                            do {
                                try await UserManager.shared.userDocument(userId: currentUser.uid).setData([
                                    "current_qualification_state" : selectedOption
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
                        .background(selectedOption == nil ? .green.opacity(0.4) : .green)
                        .foregroundStyle(.white)
                        .font(.headline)
                        .cornerRadius(40)
                }
                .disabled(selectedOption == nil)
                
                NavigationLink(destination: SetupUser5(showSignUpSignInView: $showSignUpSignInView), isActive: $navigateToNextPage) {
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

#Preview {
    SetupUser4(showSignUpSignInView: .constant(false))
}
