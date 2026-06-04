//
//  FlashcardCompletionView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 18/04/25.
//

import SwiftUI

struct FlashcardCompletionView: View {
    
    @State var studySet: StudySetModel?
    
    var body: some View {
        VStack(spacing: 20) {
            
            Spacer()
            
            Image(systemName: "checkmark")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .fontWeight(.semibold)
                .padding(20)
                .background(.green, in: Circle())
            
            Text("Greate Job!")
                .font(.title)
                .fontWeight(.semibold)
            
            VStack(spacing: 5) {
                Text("Congrulations on finishing you flashcard")
                Text("Keep up the great work!")
            }
            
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
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    FlashcardCompletionView(studySet: StudySetModel(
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
    ))
}
