//
//  WeeklyContest.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 15/01/25.
//

import SwiftUI

struct PrizeModel: Hashable {
    let position: String
    let prize : Int
}

struct WeeklyContest: View {
    
    @StateObject var vm = WeeklyContestViewModel()
    
    var body: some View {
        ZStack {
            
            Color.gray.opacity(0.1).ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading) {
//                    Text("Weekly Contest \(contestNumber)")
//                        .font(.title)
//                        .fontWeight(.semibold)
//                        .padding(.bottom, 8)
                    
                    Text("Welcome to InterViva Weekly Contest")
                        .font(.title3)
                        .padding(.bottom, 4)
                    
                    Text("⭐️Bonus Prizes⭐️")
                        .fontWeight(.semibold)
                        .padding(.bottom, 4)
                    
                    VStack(alignment: .leading) {
                        ForEach(vm.bonusPrizes, id: \.self) { i in
                            Text(i)
                                .font(.footnote)
                        }
                    }
                    .lineLimit(nil) // Allow wrapping
                    .frame(maxWidth: .infinity, alignment: .leading) // Expand the VStack
                    .padding(.bottom, 4)
                    
                    
                    HStack {
                        Image(systemName: "newspaper")
                            .foregroundStyle(.green)
                        Text("Important Note")
                            .fontWeight(.semibold)
                    }
                    
                    VStack(alignment: .leading) {
                        ForEach(vm.importantNotes, id: \.self) { i in
                            Text(i)
                        }
                    }
                    .font(.footnote)
                    .padding(.bottom, 10)
                    
                    VStack(alignment: .leading) {
                        Text("Below actions are deemed contest violations:")
                            .fontWeight(.semibold)
                        
                        ForEach(vm.contestViolationRules, id: \.self) { i in
                            Text(i)
                        }
                    }
                    .font(.footnote)
                    .padding(.bottom, 10)
                    
                    HStack(alignment: .center) {
                        Image(systemName: "megaphone.fill")
                            .foregroundStyle(.yellow)
                        
                        Text("Announcement")
                    }
                    
                    Group {
                        Text("Users ")
                        + Text("must register")
                            .foregroundStyle(.yellow)
                        
                        + Text(" to participate. we hope you enjoy this contest!")
                    }
                    .font(.footnote)
                    .padding(.bottom, 20)
                    
                    
                    HStack(alignment: .center) {
                        Image(systemName: "trophy.fill")
                            .font(.title2)
                            .foregroundStyle(.yellow)
                        
                        Text("Prize")
                            .font(.title2)
                    }
                    
                    VStack(spacing: 1) {
                        ForEach(vm.prizeArr, id: \.self) { i in
                                PrizePositionCard(position: i.position, points: i.prize)
                        }
                    }
                    .padding(.bottom, 10)
                    
                    VStack(alignment: .leading) {
                        HStack {
                            
                            if vm.isRegistered == false {
                                Text("You have not registered yet.")
                                    .font(.footnote)
                                
                                Button {
                                    if vm.currentDate < vm.convertStringToDate(vm.contestDeadline) ?? Date() {
                                        Task {
                                            await vm.registerForContest()
                                            vm.isRegistered = true
                                            vm.popupMessage = "You have successfully registered for the contest."
                                        }
                                    } else {
                                        vm.popupMessage = "oops, Contest registration is closed, Try another week. ☹️"
                                    }
                                    
                                    
                                    vm.showPopup = true
                                } label: {
                                    Text("Register Now")
                                        .font(.footnote)
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 8)
                                        .background(.green)
                                        .cornerRadius(5)
                                }
                            } else {
                                Text("You have registered.")
                                    .font(.footnote)
                                
                                
                                NavigationLink {
                                    ContestQuestionView(contestOption: .weeklyContest)
                                } label: {
                                    Text("Start Contest")
                                        .font(.footnote)
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 8)
                                        .background(.green)
                                        .cornerRadius(5)
                                }
                            }
                            
                        }
                        
                        NavigationLink {
                            
                        } label: {
                            Text("FAQ about Contest")
                                .font(.footnote)
                                .foregroundStyle(.black)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 8)
                                .background(.white)
                                .cornerRadius(5)
                        }
                    }
                    
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .navigationTitle("Weekly Contest")
        .toolbarTitleDisplayMode(.large)
        .onAppear() {
            Task {
                await vm.getContestDeadline()
                vm.isRegistered = await vm.checkUserIsRegistered()
            }
        }
        .alert(isPresented: $vm.showPopup) {
            Alert(title: Text("Weekly Contest"), message: Text(vm.popupMessage), dismissButton: .default(Text("OK")))
        }
    }
}

#Preview {
    WeeklyContest()
}
