//
//  StudyMaterialsSubTopicView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/04/25.
//

import SwiftUI

struct StudyMaterialsSubTopicView: View {
    
    @State var categoryId: String
    @State var subTopicArr: [(SubTopic, Int)] = []
    @State var showPopup: Bool = false
    @State var textFieldText: String = ""
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            VStack {
                ScrollView {
                    VStack {
                        ForEach(subTopicArr, id: \.0.id) { item in
                            
                            let subTopic = item.0
                            let quizzesCount = item.1
                            
                            NavigationLink {
                                StudyMaterialsQuizView(categoryId: categoryId, subTopicId: subTopic.id ?? "")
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
                
                Button {
                    showPopup.toggle()
                } label: {
                    Text("Add Sub Topic")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.green, in: Capsule())
                }

            }
            
            if subTopicArr.count == 0 {
                ProgressView()
            }
 
        }
        .onAppear() {
            loadArr()
        }
        .sheet(isPresented: $showPopup) {
            VStack {
                
                Spacer()
                
                Text("Create Sub Topic")
                    .font(.title)
                    .fontWeight(.semibold)
                
                Divider()
                
                Spacer()
                
                TextField("Sub Topic Name", text: $textFieldText)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                Button {
                    Task {
                        do {
                            try await QuizManager.shared.uploadSubTopic(title: textFieldText, categoryId: categoryId)
                            print("successfully added subtopic")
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
        var tempArr: [(SubTopic, Int)] = []
        
        Task {
            do {
                tempArr = try await QuizManager.shared.fetchSubTopics(categoryId: categoryId)
            } catch {
                print("Error: \(error.localizedDescription)")
            }
            
            subTopicArr = tempArr
        }
    }
}

#Preview {
    StudyMaterialsSubTopicView(categoryId: "")
}
