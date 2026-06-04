//
//  Account.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/03/25.
//

import SwiftUI

struct Account: View {
    @StateObject var vm = AccountViewModel()
    
    var body: some View {
        ZStack {
            
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            VStack {
                
                logoAndAccount
                
                ScrollView {
                    upgradePlanNow
                    
                    if let user = vm.currentUser {
                        content(user: user)
                    }
                    
                }
            }
            .padding(.horizontal)
            .onAppear() {
                Task {
                    await vm.loadCurrentUser()
                }
            }
            
            if vm.isLoading {
                ProgressView()
            }
        }
    }
    
    @ViewBuilder
    func content(user: DBUser) -> some View {
        VStack {
            
            HStack {
                Circle()
                    .frame(width: ScreenSize.width * 0.16)
                
                VStack(alignment: .leading) {
                    Text("Andrew Ainsley")
                        .fontWeight(.semibold)
                    
                    Text("andrew.ainsley@yourdomain.com")
                }
                .foregroundStyle(.black)
                
                Spacer()
                
                Image(systemName: "chevron.right")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.white)
            .cornerRadius(5)
            
            
            VStack(spacing: 16) {
                
                // 1. Scan History
                NavigationLink {
                    AIChatHistoryView()
                } label: {
                    HStack {
                        Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                            .frame(width: 24, height: 24)
                        
                        Text("AI Chat History")
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 10)
                }
                
                // 2. Admin Access with Navigation
                NavigationLink {
                    AdminScreen()
                } label: {
                    HStack {
                        Image(systemName: "person.badge.key")
                            .frame(width: 24, height: 24)
                        
                        Text("Admin Access")
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 10)
                }
                
                // 3. Create Materials
                if user.admin {
                    
                    NavigationLink {
                        StudyMaterials()
                    } label: {
                        HStack {
                            Image(systemName: "graduationcap")
                                .frame(width: 24, height: 24)
                            
                            Text("Create Materials")
                                .fontWeight(.semibold)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 10)
                    }
                }


            }
            .padding()
            .background(.white)
            .cornerRadius(10)


        }
    }
    
    var logoAndAccount: some View {
        HStack {
            Image("Vector")
                .resizable()
                .scaledToFit()
                .frame(width: 20)

            Spacer()
        }
        .overlay(
            Text("Account")
                .font(.title2)
                .fontWeight(.bold)
        )
    }
    
    var upgradePlanNow: some View {
        HStack {
            
            Image(systemName: "crown.fill")
                .foregroundStyle(.yellow)
                .padding()
                .background(.white, in: .circle)
            
            VStack(alignment: .leading) {
                Text("Upgrade Plan Now!")
                    .fontWeight(.semibold)
                Text("Enjoy all the benefits and explore more possibilities")
                    .font(.caption)
            }
            .foregroundStyle(.white)
            
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.green)
        .cornerRadius(10)
        .padding(.top, 20)
    }
}

#Preview {
    Account()
}
