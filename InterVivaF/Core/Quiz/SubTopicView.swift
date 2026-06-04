//
//  TempSubTopicView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/02/25.
//

import SwiftUI

struct SubTopicView: View {
    
    @State var arr: [(SubTopic, Int)] = []
    @State var loader: Bool = true
    var categoryId: String
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.1).ignoresSafeArea()
            
            if loader == false {
                ScrollView {
                    VStack {
                        ForEach(arr, id: \.0.id) { item in
                            
                            let subTopic = item.0
                            let quizzesCount = item.1
                            
                            NavigationLink {
                                QuizView(categoryId: categoryId, subTopicId: subTopic.id ?? "")
                            } label: {
                                SmallSubjectCard(
                                    subjectTitle: subTopic.title,
                                    count: quizzesCount,
                                    cardType: "quiz",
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
        .navigationTitle("TSubtopics")
        .task {
            await fetchArr()
        }
    }
    
    func fetchArr() async {
        do {
            arr = try await QuizManager.shared.fetchSubTopics(categoryId: categoryId)
            loader = false
        } catch {
            print(error.localizedDescription)
        }
    }
}

#Preview {
    SubTopicView(categoryId: "")
}
