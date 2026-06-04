import SwiftUI

struct CreateFlashcard: View {

    
    @State var aiQuizViewModel = AIQuizViewModel()
    @State var animate = false  // Controls visibility of loading overlay
    @State var animate2 = false  // Controls scaling animation effect
    @State var noOfFlashcardsNeeded: Int
    @State var topicOfFlashcard: String
    @State var generateWithAi: Bool
    @Environment(\.dismiss) var dismiss
    @State var saveFlashcardPopup = false
    @State var saveFlashcardTextField: String = ""
    @State var studySet: StudySetModel
    
    @StateObject var vm = CreateFlashcardViewModel()

    var body: some View {
        ZStack {
            VStack {
                VStack {
                    Text("Create Flashcards")
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .overlay(
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "arrow.left")
                        }

                        Spacer()

                        Button {
                            animate = true
                            Task {

                                let pointer = vm.questionAnswerArr.count - 1
                                if let (question, answer) = await aiQuizViewModel.fetchFlashcard(topic: topicOfFlashcard) {
                                    vm.questionAnswerArr[pointer].id = UUID().uuidString
                                    vm.questionAnswerArr[pointer].question = question
                                    vm.questionAnswerArr[pointer].answer = answer
                                    vm.questionAnswerArr[pointer].isFlipped = false
                                }
                                animate = false
                            }
                        } label: {
                            Image(systemName: "wand.and.stars")
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.blue, .purple],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .fontWeight(.bold)
                        }
                    }
                    .font(.title2)
                    .padding(.horizontal)
                )

                ScrollView(showsIndicators: false) {
                    ForEach(0..<vm.questionAnswerArr.count, id: \.self) { idx in
                        VStack(spacing: 15) {
                            qustionAnswerRow(index: idx)
                                .padding(.top, 40)

                            Divider()
                        }
                    }

                    Button {
                        addNewQuestion()
                    } label: {
                        Text("+  Add New")
                            .font(.callout)
                            .foregroundStyle(.green)
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .background(
                                .green,
                                in: .capsule.stroke(
                                    style: StrokeStyle(lineWidth: 2))
                            )
                            .padding(.horizontal, 3)
                    }
                    .padding(.bottom, 150)
                }
                .padding(.horizontal)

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
                        saveFlashcardPopup = true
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
                .offset(y: 5)
                .padding(.horizontal)
            }
            .blur(radius: animate ? 3 : 0)

            if animate {
                VStack {
                    Image(systemName: "wand.and.stars")
                        .font(.system(size: 50))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .padding(6)
                        .scaleEffect(animate2 ? 0.8 : 1.2)
                        .animation(
                            .easeInOut(duration: 0.8).repeatForever(
                                autoreverses: true),
                            value: animate2
                        )

                    Text("Generating Quiz..")
                        .font(.headline)
                }
                .padding()
                .padding()
                .padding(.horizontal)
                .background(.white)
                .cornerRadius(10)
                .shadow(color: .gray.opacity(0.3), radius: 15, x: 4, y: 4)
                .onAppear {
                    animate2 = true
                }
                .onDisappear {
                    animate2 = false
                }
            }
        }
        .sheet(
            isPresented: $saveFlashcardPopup,
            content: {
                saveFlashcard()
                    .presentationDetents([.fraction(0.4)])
                    .presentationDragIndicator(.visible)
            }
                
        )
        .onAppear {
            if generateWithAi {
                animate = true
                Task {
                    var generated: [FlashcardQuestionAnswerModel] = []

                    for _ in 0..<noOfFlashcardsNeeded {
                        if let (question, answer) =
                            await aiQuizViewModel.fetchFlashcard(
                                topic: topicOfFlashcard)
                        {
                            let card = FlashcardQuestionAnswerModel(
                                id: UUID().uuidString,
                                question: question,
                                answer: answer,
                                isFlipped: false
                            )
                            
                            generated.append(card)
                        }
                    }
                    vm.questionAnswerArr = generated

                    animate = false
                }

            }
        }
    }

    func saveFlashcard() -> some View {
        VStack(spacing: 20) {
            Text("Save Flashcard")
                .font(.title2)
                .fontWeight(.semibold)

            Divider()

            VStack(alignment: .leading) {
                Text("Flashcard Title")
                    .fontWeight(.medium)

                TextField("title..", text: $saveFlashcardTextField)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }

            Divider()

            HStack {
                Button {
                    saveFlashcardPopup = false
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
                    
                    Task {
                        let flashcardModel = FlashcardModel(
                            id: UUID().uuidString,
                            flashcardTitle: saveFlashcardTextField,
                            flashcardTopic: studySet.subjectTitle,
                            subject: studySet.subject,
                            flashcardCount: 0,
                            totalViewed: 0,
                            studySetId: studySet.id ?? ""
                        )
                        
                        await vm.uploadFlashcard(flashcard: flashcardModel, questions: vm.questionAnswerArr)
                    }
                    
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
            .offset(y: 5)
        }
        .padding()
    }

    func addNewQuestion() {
        withAnimation(.smooth) {
            vm.questionAnswerArr.append(FlashcardQuestionAnswerModel())
        }
    }

    func qustionAnswerRow(index: Int) -> some View {
        VStack(spacing: 10) {
            VStack(alignment: .leading) {
                Text("Question \(index + 1)")
                    .fontWeight(.medium)

                TextEditor(text: $vm.questionAnswerArr[index].question)
                    .frame(height: 100)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }

            VStack(alignment: .leading) {
                Text("Answer")
                    .fontWeight(.medium)

                TextEditor(text: $vm.questionAnswerArr[index].answer)
                    .frame(height: 100)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }
        }
    }
}

#Preview {
    CreateFlashcard(
        noOfFlashcardsNeeded: 4,
        topicOfFlashcard: "System Design",
        generateWithAi: false,
        studySet: StudySetModel(
            id: "", subjectTitle: "",
            flashcardCount: 0,
            exerciseCount: 0,
            accentColor: .red,
            caseType: .byYou,
            visiblity: .isPublic,
            totalViewed: 0,
            showProgress: false,
            progress: 0,
            subject: "",
            createdBy: ""
        )
    )
}
