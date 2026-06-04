//
//  AddStudySetView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 05/04/25.
//

import SwiftUI

struct AddStudySetView: View {
    
    @State var studySetTitle: String = ""
    @State var subject: String = ""
    @State var publicToggle = false
    @State var colorArr: [String] = [
        "red",
         "blue",
         "green",
         "orange",
         "purple",
         "pink",
         "yellow",
         "teal",
         "indigo",
         "gray",
         "brown",
         "cyan"
    ]
    @Environment(\.dismiss) var dismiss
    @State var selectedColor: String = "red"
    
    @StateObject var vm = AddStudySetViewModel()
    
    
    var body: some View {
            VStack(spacing: 20) {
                Text("Create Study Set")
                    .font(.title)
                    .fontWeight(.semibold)
                
                Divider()
                
                VStack(alignment: .leading) {
                    Text("Study Set Title")
                        .font(.headline)
                    
                    TextField("your study set title here..", text: $studySetTitle)
                        .padding()
                        .background(.gray.opacity(0.2))
                        .cornerRadius(10)
                }
                .padding()
                
                VStack(alignment: .leading) {
                    Text("Subject")
                        .font(.headline)
                    
                    TextField("your subject here..", text: $subject)
                        .padding()
                        .background(.gray.opacity(0.2))
                        .cornerRadius(10)
                }
                .padding()
                
                VStack(alignment: .leading) {
                    Text("Color")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 0) {
                            ForEach(0..<colorArr.count - 1, id: \.self) { idx in
                                ZStack {
                                    Circle()
                                        .frame(width: 50, height: 50)
                                        .foregroundStyle(CustomEnumForColor(rawValue: colorArr[idx])?.color ?? .red)
                                        .padding(.leading)
                                    
                                    if selectedColor == colorArr[idx] {
                                        Image(systemName: "checkmark")
                                            .font(.title2)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.white)
                                            .offset(x: 7)
                                    }
                                }
                                .onTapGesture {
                                    selectedColor = colorArr[idx]
                                }
                            }
                        }
                    }
                }
                
                Divider()
                
                VStack(alignment: .leading) {
                    Toggle("Make Study Set Public", isOn: $publicToggle)
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text("This will make the study set visible to the community, and cannot be reversed.")
                        .font(.footnote)
                        .foregroundStyle(.gray.opacity(0.7))
                }
                .padding()
                
                Divider()
                
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Text("Cancel")
                            .font(.callout)
                            .fontWeight(.semibold)
                            .foregroundStyle(.green)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.green.opacity(0.15), in: Capsule())
                    }
                    
                    Button {
                        
                        guard let user = vm.currentUser else { return }
                        
                        if publicToggle {
                            
                            let currentStudySet: StudySetModel = StudySetModel(
                                id: UUID().uuidString,
                                subjectTitle: studySetTitle,
                                flashcardCount: 0,
                                exerciseCount: 0,
                                accentColor: CustomEnumForColor(rawValue: selectedColor) ?? .red,
                                caseType: .byYou,
                                visiblity: .isPublic,
                                totalViewed: 0,
                                showProgress: false,
                                progress: 0,
                                subject: subject,
                                createdBy: user.uid
                            )
                            
                            Task {
                                do {
                                    try await vm.addStudySetToPublic(currentStudySet)
                                    print("study set added successfully")
                                } catch {
                                    print("Error adding study set: \(error.localizedDescription)")
                                }
                            }
                        } else {
                            
                            let currentStudySet: StudySetModel = StudySetModel(
                                id: UUID().uuidString,
                                subjectTitle: studySetTitle,
                                flashcardCount: 0,
                                exerciseCount: 0,
                                accentColor: CustomEnumForColor(rawValue: selectedColor) ?? .red,
                                caseType: .byYou,
                                visiblity: .isPrivate,
                                totalViewed: 0,
                                showProgress: false,
                                progress: 0,
                                subject: subject,
                                createdBy: user.uid
                            )
                            
                            Task {
                                do {
                                    try await vm.addStudySetToPrivate(currentStudySet)
                                    print("study set added successfully")
                                } catch {
                                    print("Error adding study set: \(error.localizedDescription)")
                                }
                            }
                        }
                        
                        dismiss()
                    } label: {
                        Text("Save")
                            .font(.callout)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.green, in: Capsule())
                    }
                }
                .padding()
            }
            .onAppear() {
                Task {
                    await vm.getCurrentUser()
                }
            }
    }
}

#Preview {
    AddStudySetView()
}
