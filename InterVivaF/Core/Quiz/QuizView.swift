//
//  TempQuizView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/02/25.
//

import SwiftUI

struct QuizView: View {
    
    @State var arr: [(Quiz, Int)] = []
    @State var loader: Bool = true
    var categoryId: String
    var subTopicId: String
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.1).ignoresSafeArea()
            
            if loader == false {
                ScrollView {
                    VStack {
                        ForEach(arr, id: \.0.id) { item in
                            
                            let quiz = item.0
                            let questionCount = item.1
                            
                            NavigationLink {
                                QuestionView(
                                    categoryId: categoryId,
                                    subTopicId: subTopicId,
                                    quizzesId: quiz.id ?? "",
                                    asQuiz: true,
                                    asExercise: false
                                )
                            } label: {
                                SmallSubjectCard(
                                    subjectTitle: quiz.title,
                                    count: questionCount,
                                    cardType: "questions",
                                    internalTopic: nil,
                                    topic: nil,
                                    totalViewed: 0,
                                    onEllipsisPressed: nil
                                )
                                .foregroundStyle(.black)
                            }

                        }
                    }
                    .padding()
                }
            } else {
                ProgressView()
            }
        }
        .navigationTitle("TQuiz")
        .task {
            await fetchArr()
        }

    }
    
    func fetchArr() async {
        do {
            arr = try await QuizManager.shared.fetchQuizzes(categoryId: categoryId, subTopicId: subTopicId)
            loader = false
        } catch {
            print(error.localizedDescription)
        }
    }
}

#Preview {
    QuizView(categoryId: "", subTopicId: "")
}
