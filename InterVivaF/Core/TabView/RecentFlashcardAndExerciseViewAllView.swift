//
//  RecentFlashcardAndExerciseViewAllView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 02/05/25.
//

import SwiftUI

struct RecentFlashcardAndExerciseViewAllView: View {
    
    @State var recentFlashcardArr: [FlashcardModel] = []
    @State var recentExerciseArr: [ExerciseModel] = []
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            ScrollView {
                VStack(spacing: 20) {
                    VStack(alignment: .leading) {
                        Text("Flashcards")
                            .font(.title)
                        
                        ForEach(recentFlashcardArr) { ele in
                            NavigationLink {
                                Flashcard(
                                    navigationTitle: ele.flashcardTitle,
                                    flashcardId: ele.id ?? ""
                                )
                            } label: {
                                MiniSubjectCard(
                                    subjectTitle: ele.flashcardTitle,
                                    cardType: "flashcard",
                                    count: ele.flashcardCount,
                                    onEllipsisPressed: nil
                                )
                            }
                        }
                    }
                    
                    VStack(alignment: .leading) {
                        Text("Exercises")
                            .font(.title)
                        
                        ForEach(recentExerciseArr) { ele in
                            NavigationLink {
                                Exercise(
                                    navigationTitle: ele.exerciseTitle,
                                    exerciseId: ele.id ?? ""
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
                .padding(.horizontal, 20)
            }
        }
        .navigationTitle("Recent")
    }
}

#Preview {
    RecentFlashcardAndExerciseViewAllView()
}
