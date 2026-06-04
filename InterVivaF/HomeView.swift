//
//  HomeView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct HomeView: View {
    
    @Binding var showSignUpSignInView : Bool
    @State var currentUser : AuthDataResultModel? = nil
    
    var body: some View {
//        NavigationStack {
//            VStack(spacing: 10) {
//                Text("Home View")
//                
//                if let currentUser {
//                    Text(currentUser.uid)
//                }
//                
//                Button {
//                    Task {
//                        try AuthenticationManager.shared.signOut()
//                        showSignUpSignInView = true
//                    }
//                    
//                } label: {
//                    Text("Sign out")
//                        .foregroundStyle(.white)
//                        .padding()
//                        .background(.red)
//                    
//                }
//                
//                NavigationLink {
//                    SubjectSelectionView()
//                } label: {
//                    Text("Video call")
//                        .foregroundStyle(.white)
//                        .padding()
//                        .background(.blue.gradient)
//                        .cornerRadius(10)
//                }
//                
//                
//            }
//            .onAppear() {
//                Task {
//                    currentUser = try AuthenticationManager.shared.getCurrentUser()
//                }
//            }
//        }
        MainTabView()
    }
}

#Preview {
    HomeView(showSignUpSignInView: .constant(false))
}
