//
//  ExerciseViewAllView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 18/04/25.
//

import SwiftUI

struct ExerciseViewAllView: View {
    
    @State var exerciseArr: [ExerciseModel]
    @State var studySetId: String?
    @State var isAlreadyAddedToLibrary: Bool?
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading) {
                    
                    Text("\(exerciseArr.count) questions")
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack {
                        ForEach(exerciseArr) { ele in
                            NavigationLink {
                                Exercise(
                                    navigationTitle: ele.exerciseTitle,
                                    exerciseId: ele.id ?? "",
                                    studySetId: studySetId,
                                    isAlreadyAddedToLibrary: isAlreadyAddedToLibrary
                                )
                            } label: {
                                MiniSubjectCard(
                                    subjectTitle: ele.exerciseTitle,
                                    cardType: "questions",
                                    count: ele.exerciseCount,
                                    onEllipsisPressed: nil
                                )
                            }
                        }
                    }
                }
                .navigationTitle("Exercises")
                .padding()
            }

        }
    }
}

#Preview {
    ExerciseViewAllView(exerciseArr: [])
}
