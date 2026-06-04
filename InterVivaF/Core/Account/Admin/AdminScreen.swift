//
//  AdminScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 19/04/25.
//

import SwiftUI

struct AdminScreen: View {
    
    @State var code: String = ""
    @State var isAdmin: Bool = false
    @State var currentUser: AuthDataResultModel? = nil
    @State var showAlert: Bool = false
    @State var alertMsg: String = ""
    @State var showProgressView: Bool = false
    
    var body: some View {
        ZStack {
            
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            if showProgressView {
                ProgressView()
            } else {
                if isAdmin {
                    VStack {
                        
                        Image(systemName: "person.badge.key.fill")
                            .font(.system(size: ScreenSize.width / 5))
                            .foregroundStyle(.blue)
                        
                        Text("You are an admin")
                            .font(.title)
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("You are an admin user, you can manage and create content like quizzes, mock interviews, contest etc.")
                            
                            Text("If you want to cancel your admin status, please ")
                            +
                            Text("click here")
                                .foregroundStyle(.blue)
                        }
                        .padding(.top, 20)
                    }
                    .padding()
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Admins can manage and create content like quizzes, mock interviews, contest etc. Please enter your secure access code to proceed.")
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Enter Admin Code")
                                    .fontWeight(.semibold)
                                
                                TextField("code", text: $code)
                                    .padding()
                                    .background(.gray.opacity(0.2))
                                    .cornerRadius(10)
                            }
                            
                            Button {
                                
                                guard let user = currentUser else { return }
                                
                                if code == "IAMADMIN" {
                                    UserManager.shared.userDocument(userId: user.uid).setData([
                                        "admin": true
                                    ], merge: true)
                                    
                                    alertMsg = "Congratulation, you are an admin now. 😇"
                                    isAdmin = true
                                } else {
                                    alertMsg = "Invalid Code"
                                }
                                 
                                showAlert = true
                            } label: {
                                Text("Enter")
                                    .foregroundStyle(.white)
                                    .fontWeight(.semibold)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(.green)
                                    .cornerRadius(10)
                            }
                            
                        }
                        .padding(.horizontal)
                        .navigationBarTitleDisplayMode(.large)
                    }
                }
            }
            
            
        }
        .navigationTitle("Admin Access")
        .navigationBarTitleDisplayMode(.large)
        .onAppear() {
            showProgressView = true
            Task {
                
                do {
                    let user = try AuthenticationManager.shared.getCurrentUser()
                    currentUser = user
                    
                    let snapshot =  try await UserManager.shared.userDocument(userId: user.uid).getDocument()
                    
                    let data = snapshot.data() ?? [:]
                    
                    isAdmin = data["admin"] as? Bool ?? false
                } catch {
                    print("Error in the admin section: \(error.localizedDescription)")
                }
                
                showProgressView = false
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Admin Access"), message: Text(alertMsg), dismissButton: .default(Text("Ok")))
        }
    }
}

#Preview {
    AdminScreen()
}
