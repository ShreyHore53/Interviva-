//
//  TempQuizCategoryView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/02/25.
//

import SwiftUI

struct QuizCategoryView: View {

    @State var arr: [(QuizCategory, Int)] = []
    @State var loader: Bool = true

    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.1).ignoresSafeArea()

                if loader == false {
                    ScrollView {
                        VStack {
                            ForEach(arr, id: \.0.id) { item in
                                let category = item.0
                                let subTopicCount = item.1
                                
                                NavigationLink {
                                    SubTopicView(categoryId: category.id ?? "")
                                } label: {
                                    SmallSubjectCard(
                                        subjectTitle: category.title,
                                        count: subTopicCount,
                                        cardType: "Subtopics",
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
            .navigationTitle("TQuiz Category")
            .task {
                await fetchArr()
            }
        }
    }

    func fetchArr() async {
        do {
            arr = try await QuizManager.shared.fetchCategories()
            loader = false
        } catch {
            print(error.localizedDescription)
        }

    }
}

#Preview {
    QuizCategoryView()
}
