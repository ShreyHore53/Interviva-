//
//  Exercises.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import SwiftUI

struct Exercises: View {
    @StateObject var vm = ExercisesViewModel()
    var body: some View {
        ZStack {
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack {
                        ForEach(vm.exerciseArr) { ele in
                            NavigationLink {
                                Exercise(
                                    navigationTitle: ele.exerciseTitle,
                                    exerciseId: ele.id ?? ""
                                )
                            } label: {
                                SmallSubjectCard(
                                    subjectTitle: ele.exerciseTitle,
                                    count: ele.exerciseCount,
                                    cardType: "questions",
                                    internalTopic: ele.exerciseTopic,
                                    topic: ele.subject,
                                    totalViewed: ele.totalViewed,
                                    onEllipsisPressed: nil
                                )
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.bottom, 100)
                }
            }
            
            if vm.exerciseArr.count == 0 {
                ProgressView()
            }
        }
        .onAppear() {
            Task {
                await vm.fetchExercises()
            }
        }
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        Exercises()
    }
}
