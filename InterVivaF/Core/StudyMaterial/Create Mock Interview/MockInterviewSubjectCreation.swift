//
//  MockInterviewSubjectCreation.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/04/25.
//

import Firebase
import FirebaseFirestore
import SwiftUI

struct MockInterviewSubjectCreation: View {

    @State var subjectArr: [SubjectModel] = []
    @State var showPopup: Bool = false
    @State var subjectName: String = ""
    @State var subjectTopic: String = ""

    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack {
                        ForEach(subjectArr) { ele in
                            VideoCallCard(
                                title: ele.subjectName,
                                topic: ele.subjectTopic,
                                totalOnline: ele.onlineParticipants
                            )
                        }
                    }
                }
                .padding(.horizontal)
                .onAppear {
                    Task {
                        await loadArr()
                    }
                }
                
                Button {
                    showPopup = true
                } label: {
                    Text("Add Subject")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.green, in: Capsule())
                }

            }
            .refreshable {
                await loadArr()
            }
        }
        .navigationTitle("Create Mock Interview")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showPopup) {
            VStack {
                
                Spacer()
                
                Text("Create Mock Interview Subject")
                    .font(.title)
                    .fontWeight(.semibold)
                
                Divider()
                
                Spacer()
                
                
                TextField("Subject Name", text: $subjectName)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                TextField("Subject Topic", text: $subjectTopic)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                Spacer()
                
                Button {
                    Task {
                        do {
                            try await VideoCallService.shared.uploadSubject(
                                subject: SubjectModel(
                                    id: UUID().uuidString,
                                    subjectName: subjectName,
                                    subjectTopic: subjectTopic,
                                    onlineParticipants: 0
                                )
                            )
                            print("successfully added mock interview")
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
            .presentationDetents([.fraction(0.4)])
            .presentationDragIndicator(.visible)
        }
    }

    func loadArr() async {

        do {
            let snapshot = try await Firestore.firestore().collection(
                "all_subjects"
            ).getDocuments()

            var results: [SubjectModel] = []

            for document in snapshot.documents {
                if let doc = try? document.data(as: SubjectModel.self) {
                    results.append(doc)
                }
            }

            DispatchQueue.main.async {
                self.subjectArr = results
            }
        } catch {
            print("Error while loading data: \(error.localizedDescription)")
        }
    }
}

#Preview {
    MockInterviewSubjectCreation()
}
