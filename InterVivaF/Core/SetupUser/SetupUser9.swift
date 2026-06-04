//
//  SetupUser9.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct SetupUser9: View {
    
    @Binding var showSignUpSignInView : Bool
    @State var hour : Int = 20
    @State var minutes : Int = 5
    @State var currentUser : AuthDataResultModel? = nil
    @State var navigateToNextPage : Bool = false
    
    var body: some View {
        VStack {
            
            Spacer()
            
            Group {
                Text("Set your study reminder")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 1)

                Text("Choose a time for your daily study reminder.")
                    .font(.callout)
                    .fontWeight(.light)
                    .foregroundStyle(.black.opacity(0.6))
                    .padding(.bottom, 90)
                    .padding(.horizontal, 5)
            }
            .multilineTextAlignment(.center)
            
            HStack {
                Picker("Select your age", selection: $hour) {
                    ForEach(0..<24) { hour in
                        let temp = (hour / 10 == 0) ? "0\(hour)" : "\(hour)"
                        Text("\(temp)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.green)
                            .tag(hour)
                    }
                }
                .frame(width: 80)
                .pickerStyle(.inline)
                .scaleEffect(2)
                
                Spacer()
                
                Text(":")
                    .font(.system(size: 60))
                    .fontWeight(.semibold)
                    .foregroundStyle(.green)
                    .offset(y: -7)
                
                Spacer()
                
                Picker("Select your age", selection: $minutes) {
                    ForEach(0..<60) { minutes in
                        let temp = (minutes / 10 == 0) ? "0\(minutes)" : "\(minutes)"
                        Text("\(temp)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.green)
                            .tag(minutes)
                    }
                }
                .frame(width: 80)
                .pickerStyle(.inline)
                .scaleEffect(2)
            }
            .padding(.horizontal, 60)
            
            Spacer()
            
            VStack {
                Button {
                    if let currentUser {
                        Task {
                            do {
                                try await UserManager.shared.userDocument(userId: currentUser.uid).setData([
                                    "study_Remainder" : "\(hour) : \(minutes)"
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
                        .background(.green)
                        .foregroundStyle(.white)
                        .font(.headline)
                        .cornerRadius(40)
                }
                
                NavigationLink(destination: SetupUser10(showSignUpSignInView: $showSignUpSignInView), isActive: $navigateToNextPage) {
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
    SetupUser9(showSignUpSignInView: .constant(false))
}
