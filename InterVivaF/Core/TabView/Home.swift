//
//  Home.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/03/25.
//

import SwiftUI

struct Home: View {
    
    @StateObject var vm = HomeViewModel()

    var body: some View {
        ZStack {

            Color.gray.opacity(0.2).ignoresSafeArea()

            VStack {
                
                logoHomeEllipsis
                    .padding(.horizontal)
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading ,spacing: 30) {
                        
                        UpgradePremiumCard()
                            .padding(.horizontal)
                        
                        if vm.recentStudySets.count != 0 {
                            recentStudySetsAndCards
                        } else {
                            ProgressView()
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        
                        contest
                        
                        TipsForYouAndCards
                        
                        mockInterview
                        
                        VStack(alignment: .leading) {
                            HStack {
                                Text("Quiz")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                            .padding(.horizontal)
                            
                            NavigationLink {
                                QuizCategoryView()
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("Quiz Time!")
                                            .font(.title3)
                                            .fontWeight(.semibold)
                                            .foregroundColor(.primary)
                                        
                                        Text("Test your knowledge with fun questions.")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    Spacer()
                                    
                                    Image(systemName: "play.circle.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(.green)
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                                .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 3)
                                .padding(.horizontal)
                            }
                        }
                        .offset(y: -ScreenSize.height * 0.03)
                        
                        
                    }
                    .padding(.bottom, 150)
                    .padding(.top, 20)
                }
            }
            .animation(.default, value: vm.recentStudySets.count)
        }
        .onAppear() {
            Task {
                await vm.fetchRecentStudySets()
            }
        }
        .refreshable {
            Task {
                await vm.fetchRecentStudySets()
            }
        }
    }
    
    var mockInterview: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Mock Interview")
                    .font(.title3)
                    .fontWeight(.semibold)
            }
            .padding(.horizontal)
            
            NavigationLink {
                SubjectSelectionView()
            } label: {
                MainVideoCallCard()
            }
        }
        .offset(y: -ScreenSize.height * 0.03)
    }
    
    var contest: some View {
        VStack {
            HStack {
                Text("Contest")
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Spacer()
                
                NavigationLink {
                    MultiContestView()
                } label: {
                    Group {
                        Text("View All")
                        Image(systemName: "arrow.right")
                    }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.green)
                }
                
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    
                    NavigationLink {
                        WeeklyContest()
                    } label: {
                        MiniContestCard(
                            dayOption: .sunday,
                            contestOption: .weeklyContest,
                            meridiemOption: .am,
                            time: "8:00",
                            memberJoined: 34
                        )
                    }
                    
                    NavigationLink {
                        BiweeklyContest()
                    } label: {
                        MiniContestCard(
                            dayOption: .saturday,
                            contestOption: .biweeklyContest,
                            meridiemOption: .am,
                            time: "10:00",
                            memberJoined: 34
                        )
                    }
                    
                }
                .foregroundStyle(.black)
                .padding(.horizontal)
            }
            
        }
    }

    var logoHomeEllipsis: some View {
        HStack(alignment: .center) {
            Image("Vector")
                .resizable()
                .scaledToFit()
                .frame(width: 20)

            Spacer()

            Text("Home")
                .font(.title2)
                .fontWeight(.bold)

            Spacer()

            Image(systemName: "ellipsis")
                .font(.title2)
                .fontWeight(.semibold)
                .rotationEffect(.degrees(90))
            
        }
    }
    
    var recentStudySetsAndCards: some View {
        VStack {
            HStack {
                Text("Recent Study Sets")
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Group {
                    Text("View All")
                    Image(systemName: "arrow.right")
                }
                .font(.caption)
                .fontWeight(.medium)
                .foregroundStyle(.green)
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(vm.recentStudySets) { ele in
                        NavigationLink {
                            SubjectDetailedView(studySet: ele, bottomButton: .addNew)
                        } label: {
                            SubjectCard(
                                subjecTitle: ele.subjectTitle,
                                flashcards: ele.flashcardCount,
                                exercises: ele.exerciseCount,
                                caseType: ele.caseType,
                                visibilityType: ele.visiblity,
                                totalViewed: ele.totalViewed,
                                showProgress: ele.showProgress,
                                progress: ele.progress,
                                accentColor: ele.accentColor,
                                onEllipsisPressed: nil
                            )
                        }
                    }
                    .padding(.trailing)
                }
                .padding(.leading)
            }
        }
    }
    
    var TipsForYouAndCards: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Tips for you")
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Spacer()
                
                NavigationLink {
                    TipsForYouViewAllView(tipsForYouArr: vm.TipsForYouCardArray)
                } label: {
                    Group {
                        Text("View All")
                        Image(systemName: "arrow.right")
                    }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.green)
                }
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 0) {
                    ForEach(0..<vm.TipsForYouCardArray.count) { idx in
                        NavigationLink {
                            TipsForYouDetailView(tipsForYouModel: vm.TipsForYouCardArray[idx])
                        } label: {
                            TipsForYouCard(
                                imageName: vm.TipsForYouCardArray[idx].imageName,
                                title: vm.TipsForYouCardArray[idx].title,
                                bgColor: CustomEnumForColor(rawValue: vm.TipsForYouCardArray[idx].bgColor)?.color ?? .red,
                                btnColor: CustomEnumForColor(rawValue: vm.TipsForYouCardArray[idx].btnColor)?.color ?? .red,
                                showButton: vm.TipsForYouCardArray[idx].showButton,
                                name: vm.TipsForYouCardArray[idx].name,
                                position: vm.TipsForYouCardArray[idx].position
                            )
                            .padding(.leading)
                        }

                    }
                }
                .padding(.trailing)
                .padding(.top, 10)
                .padding(.bottom, 20)
            }
        }
    }
}

#Preview {
    Home()
}
