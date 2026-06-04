//
//  StudyMaterialsQuizView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/04/25.
//

import SwiftUI

struct StudyMaterialsQuizView: View {
    
    @State var quizzesArr: [(Quiz, Int)] = []
    @State var categoryId: String
    @State var subTopicId: String
    @State var showPopup: Bool = false
    @State var textFieldText: String = ""
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            VStack {
                ScrollView {
                    VStack {
                        ForEach(quizzesArr, id: \.0.id) { item in
                            
                            let quiz = item.0
                            let questionCount = item.1
                            
                            NavigationLink {
                                StudyMaterialsQuestionView(
                                    categoryId: categoryId,
                                    subTopicId: subTopicId,
                                    quizzesId: quiz.id ?? ""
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
                
                Button {
                    showPopup.toggle()
                } label: {
                    Text("Add Quiz")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.green, in: Capsule())
                }

            }
            
            if quizzesArr.count == 0 {
                ProgressView()
            }
            
        }
        .onAppear() {
            loadArr()
        }
        .sheet(isPresented: $showPopup) {
            VStack {
                
                Spacer()
                
                Text("Create Quiz")
                    .font(.title)
                    .fontWeight(.semibold)
                
                Divider()
                
                Spacer()
                
                TextField("Quiz Name", text: $textFieldText)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                Button {
                    Task {
                        do {
                            try await QuizManager.shared.uploadQuizzes(title: textFieldText, categoryId: categoryId, subTopicId: subTopicId)
                            print("successfully added quiz")
                        } catch {
                            print("Error while uploading category: \(error.localizedDescription)")
                        }
                    }
                } label: {
                    Text("Save")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.green, in: Capsule())
                }

            }
            .presentationDetents([.fraction(0.3)])
            .presentationDragIndicator(.visible)
        }
        .refreshable {
            loadArr()
        }
    }
    
    func loadArr() {
        var tempArr: [(Quiz, Int)] = []
        
        Task {
            do {
                tempArr = try await QuizManager.shared.fetchQuizzes(categoryId: categoryId, subTopicId: subTopicId)
            } catch {
                print("Error: \(error.localizedDescription)")
            }
            
            quizzesArr = tempArr
        }
    }
}

#Preview {
    StudyMaterialsQuizView(categoryId: "", subTopicId: "")
}
