//
//  Exercise.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/04/25.
//

import SwiftUI

struct Exercise: View {
    
    @StateObject var vm = ExerciseViewModel()
    @State var navigationTitle: String
    @State var exerciseId: String
    @State var studySetId: String?
    @State var isAlreadyAddedToLibrary: Bool?
    @State var studySet: StudySetModel?
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack {
                        HStack {
                            Text("\(vm.questionArr.count) questions")
                            
                            Spacer()
                        }
                        
                        ForEach(vm.questionArr) { ele in
                            Text(ele.question)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(.white)
                                .cornerRadius(5)
                                .padding(.vertical, 3)
                        }
                        
                    }
                    .padding()
                }
                
                NavigationLink {
                    QuestionView(
                        categoryId: "",
                        subTopicId: "",
                        quizzesId: "",
                        asQuiz: false,
                        asExercise: true,
                        exerciseArr: vm.questionArr,
                        studySet: studySet
                    )
                } label: {
                    Text("Take Exercise")
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green, in: Capsule())
                        .padding(.horizontal)
                        .padding(.vertical, 4)
                        .offset(y: 5)
                        .background(.white)
                }
                
            }
        }
        .navigationTitle(navigationTitle)
        .navigationBarTitleDisplayMode(.large)
        .onAppear() {
            Task {
                await vm.fetchExercises(exerciseId: exerciseId)
                
                if isAlreadyAddedToLibrary ?? false {
                    guard let studySetId = studySetId else { return }
                    await RecentItemService.shared.addRecentExerciseToRecentArr(studySetId: studySetId, exerciseId: exerciseId)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        Exercise(
            navigationTitle: "Database",
            exerciseId: "",
            studySetId: "",
            isAlreadyAddedToLibrary: false,
            studySet: StudySetModel(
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
            )
        )
    }
}
