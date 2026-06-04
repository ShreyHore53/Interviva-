//
//  StudyMaterialsQuizCategoryView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 23/04/25.
//

import SwiftUI

struct StudyMaterialsQuizCategoryView: View {
    @State var quizCategoryArr: [(QuizCategory, Int)] = []
    @State var showPopup: Bool = false
    @State var textFieldText: String = ""
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            VStack {
                ScrollView {
                    VStack {
                        ForEach(quizCategoryArr, id: \.0.id) { item in
                            let category = item.0
                            let subTopicCount = item.1
                            
                            NavigationLink {
                                StudyMaterialsSubTopicView(categoryId: category.id ?? "")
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
                
                Button {
                    showPopup.toggle()
                } label: {
                    Text("Add Subject Category")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.green, in: Capsule())
                }

            }
            
            if quizCategoryArr.count == 0 {
                ProgressView()
            }
            
        }
        .onAppear() {
            loadArr()
        }
        .navigationTitle("Create Quiz")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showPopup) {
            VStack {
                
                Spacer()
                
                Text("Create Subject Category")
                    .font(.title)
                    .fontWeight(.semibold)
                
                Divider()
                
                Spacer()
                
                TextField("Subject Category Name", text: $textFieldText)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                Button {
                    Task {
                        do {
                            try await QuizManager.shared.uploadCategories(title: textFieldText)
                            print("successfully added category")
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
        var tempArr: [(QuizCategory, Int)] = []
        
        Task {
            do {
                tempArr = try await QuizManager.shared.fetchCategories()
            } catch {
                print("Error: \(error.localizedDescription)")
            }
            
            quizCategoryArr = tempArr
        }
    }
}

#Preview {
    StudyMaterialsQuizCategoryView()
}
