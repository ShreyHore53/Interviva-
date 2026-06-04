//
//  StudySet.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import SwiftUI

struct StudySet: View {
    
    @StateObject var vm = StudySetViewModel()
    
    var body: some View {
        ZStack {
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 12) {
                        ForEach(vm.studySetArr) { ele in
                            
                            NavigationLink {
                                SubjectDetailedView(studySet: ele, bottomButton: .addToLibrary)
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
                                .padding(.horizontal)
                            }

                        }
                    }
                    .padding(.bottom, 100)
                }
            }
            
            if vm.studySetArr.count == 0 {
                ProgressView()
            }
        }
        .onAppear() {
            Task {
                await vm.fetchStudySets()
            }
        }
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        StudySet()
    }
}
