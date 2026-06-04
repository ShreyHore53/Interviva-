//
//  CongratsView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 11/02/25.
//

import SwiftUI

struct CongratsView: View {
    
    var totalQuestions: Int
    var correctAnswers: Int
    var actualProgress: Int
    
    @State private var showProgress = false
    @State var studySet: StudySetModel?

    var body: some View {
        ZStack {
            VStack {
                Spacer()
                
                Text("Congratulations!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.bottom, 40)

                if showProgress {
                    ProgressCircle(actualProgress: actualProgress)
                } else {
                    // Placeholder to prevent layout shift
                    ProgressCircle(actualProgress: 0)
                        .hidden()
                }

                Text("Your Score")
                    .font(.title)
                    .fontWeight(.semibold)
                    .padding(.vertical, 10)
                
                VStack(alignment: .center) {
                    Text("\(correctAnswers) correct and \(totalQuestions - correctAnswers) incorrect")
                    Text("Keep up the great work!")
                }
                .font(.subheadline)
                .foregroundStyle(.gray.opacity(0.9))
                
                Spacer()

                Divider()
                    .padding(.bottom, 10)
                
                HStack {
                    NavigationLink {
                        MainTabView()
                    } label: {
                        Text("Go To Home")
                            .font(.footnote)
                            .foregroundStyle(.cyan)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                            .padding(.vertical)
                            .frame(maxWidth: .infinity)
                            .background(Color(red: 237/255, green: 248/255, blue: 249/255))
                            .clipShape(RoundedRectangle(cornerRadius: 25))
                    }

                    if studySet != nil {
                        Spacer()

                        NavigationLink {
                            SubjectDetailedView(studySet: studySet ?? StudySetModel(
                                id: "",
                                subjectTitle: "",
                                flashcardCount: 0,
                                exerciseCount: 0,
                                accentColor: .red,
                                caseType: .byYou,
                                visiblity: .isPrivate,
                                totalViewed: 0,
                                showProgress: false,
                                progress: 0.0,
                                subject: "",
                                recentFlashcardIds: [],
                                recentExerciseIds: [],
                                createdBy: ""
                            ), selectedIndex: 1)
                        } label: {
                            Text("View My Progress")
                                .font(.footnote)
                                .foregroundStyle(.white)
                                .fontWeight(.semibold)
                                .padding(.horizontal)
                                .padding(.vertical)
                                .frame(maxWidth: .infinity)
                                .background(Color(red: 75/255, green: 166/255, blue: 182/255))
                                .clipShape(RoundedRectangle(cornerRadius: 25))
                        }
                    }
                }
                .padding(.horizontal, 10)
            }
            
            PartyEffect()
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                showProgress = true
            }
        }
    }
}

struct tempButton: View {
    var body: some View {
        HStack {
            NavigationLink {
                
            } label: {
                Text("Go To Home")
                    .font(.footnote)
                    .foregroundStyle(.cyan)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                    .padding(.vertical)
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 237/255, green: 248/255, blue: 249/255))
                    .clipShape(RoundedRectangle(cornerRadius: 25))
            }

            Spacer()

            NavigationLink {
                
            } label: {
                Text("View My Progress")
                    .font(.footnote)
                    .foregroundStyle(.white)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                    .padding(.vertical)
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 75/255, green: 166/255, blue: 182/255))
                    .clipShape(RoundedRectangle(cornerRadius: 25))
            }
        }
        .padding(.horizontal, 10)
    }
}


#Preview {
    tempButton()
}
