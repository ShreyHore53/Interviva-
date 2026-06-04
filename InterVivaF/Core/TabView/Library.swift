//
//  Library.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/03/25.
//

import SwiftUI

struct Library: View {
    @StateObject var vm = LibraryDetailViewModel()
    var body: some View {
        ZStack {

            Color.gray.opacity(0.2).ignoresSafeArea()

            VStack {

                logoAndLibrary

                ScrollView(showsIndicators: false) {
                    VStack {
                        ForEach(vm.userSpecificStudySetArr) { ele in
                            NavigationLink {
                                SubjectDetailedView(studySet: ele, bottomButton: .addNew)
                            } label: {
                                SubjectCard(
                                    subjecTitle: ele.subjectTitle,
                                    flashcards: ele.flashcardCount,
                                    exercises: ele.exerciseCount,
                                    caseType: ele.caseType,
                                    visibilityType: ele.visiblity,
                                    totalViewed: nil,
                                    showProgress: ele.showProgress,
                                    progress: ele.progress,
                                    accentColor: ele.accentColor,
                                    onEllipsisPressed: nil
                                )
                                .padding(.horizontal)
                            }

                        }
                    }
                    .padding(.bottom, ScreenSize.height / 5)
                }
            }
            
            if vm.userSpecificStudySetArr.count == 0 {
                ProgressView()
            }

        }
        .onAppear() {
            Task {
                vm.getCurrentUser()
                await vm.fetchUserSpecificStudySetArr()
            }
        }
        .refreshable {
            await vm.fetchUserSpecificStudySetArr()
        }
    }

    var logoAndLibrary: some View {
        HStack {
            Image("Vector")
                .resizable()
                .scaledToFit()
                .frame(width: 20)

            Spacer()
        }
        .padding(.horizontal)
        .overlay(
            Text("Library")
                .font(.title2)
                .fontWeight(.bold)
        )
    }
}

#Preview {
    Library()
}
