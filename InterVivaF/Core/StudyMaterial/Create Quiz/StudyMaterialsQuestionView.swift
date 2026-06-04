//
//  StudyMaterialsQuestionView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/04/25.
//

import SwiftUI

struct StudyMaterialsQuestionView: View {

    @Environment(\.dismiss) var dismiss
    @State var animate = false
    @State var animate2 = false
    @StateObject var aiQuizViewModel = AIQuizViewModel()
    @State var topicOfQuestion: String = ""
    @State var exerciseArr: [ExerciseQuestionAnswerModel] = [
        ExerciseQuestionAnswerModel()
    ]
    @State var questionWithAI: Bool = false
    @State var categoryId: String
    @State var subTopicId: String
    @State var quizzesId: String

    var body: some View {
        ZStack {
            VStack {
                HStack {

                    Spacer()

                    Button {
                        
                        if topicOfQuestion.count == 0 {
                            questionWithAI = true
                        } else {
                            settingAIGeneratedResponseIntoTheScreen()
                        }

                    } label: {
                        Image(systemName: "wand.and.stars")
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing)
                            )
                            .fontWeight(.bold)
                    }

                }
                .font(.title2)
                .padding(.horizontal)

                ScrollView {
                    ForEach(0..<exerciseArr.count, id: \.self) { idx in
                        questionAndOptionsRow(index: idx)

                        Divider()
                    }

                    Button {
                        addQuestionAndOption()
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
                            .padding(.horizontal, 15)
                    }
                    .padding(.bottom, 150)
                }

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
                        Task {
                            for ele in 0..<exerciseArr.count {
                                do {
                                    try await QuizManager.shared.uploadQuestions(
                                        question: exerciseArr[ele].question,
                                        options: [exerciseArr[ele].option1, exerciseArr[ele].option2, exerciseArr[ele].option3, exerciseArr[ele].option4],
                                        correctOption: exerciseArr[ele].correctOption,
                                        categoryId: categoryId,
                                        subTopicId: subTopicId,
                                        quizzesId: quizzesId
                                    )
                                } catch {
                                    print("Error while uploading question: \(error.localizedDescription)")
                                }
                                
                            }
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
                .padding(.horizontal)
            }
            .blur(radius: aiQuizViewModel.isLoading ? 3 : 0)
            .onAppear() {
                loadArr()
            }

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
        .sheet(isPresented: $questionWithAI) {
            generateQuestionsWithAI
                .presentationDetents([.fraction(0.5)])
                .presentationDragIndicator(.visible)
        }
        .navigationBarBackButtonHidden(true)
    }
    
    func loadArr() {
        var tempArr: [Question] = []
        
        Task {
            do {
                tempArr = try await QuizManager.shared.fetchQuestions(categoryId: categoryId, subTopicId: subTopicId, quizzesId: quizzesId)
            } catch {
                print("Error: \(error.localizedDescription)")
            }
            
            var tempArr2: [ExerciseQuestionAnswerModel] = []
            
            
            for i in 0..<tempArr.count {
                tempArr2.append(
                    ExerciseQuestionAnswerModel(
                        id: tempArr[i].id,
                        question: tempArr[i].question,
                        option1: tempArr[i].options[0],
                        option2: tempArr[i].options[1],
                        option3: tempArr[i].options[2],
                        option4: tempArr[i].options[3],
                        correctOption: tempArr[i].correctOption
                    )
                )
            }
            
            exerciseArr = tempArr2
            
            if tempArr2.count == 0 {
                exerciseArr.append(ExerciseQuestionAnswerModel())
            }
        }
    }
    
    func settingAIGeneratedResponseIntoTheScreen() {
        animate = true
        Task {
            var fetchedAIQuiz: AIQuiz? =
                await aiQuizViewModel.fetchExercise(
                    topic: topicOfQuestion)

            if let fetchedAIQuiz = fetchedAIQuiz {
                var pointer = exerciseArr.count - 1

                exerciseArr[pointer].id = UUID().uuidString
                exerciseArr[pointer].question =
                    fetchedAIQuiz.question
                exerciseArr[pointer].option1 =
                    fetchedAIQuiz.options[0]
                exerciseArr[pointer].option2 =
                    fetchedAIQuiz.options[1]
                exerciseArr[pointer].option3 =
                    fetchedAIQuiz.options[2]
                exerciseArr[pointer].option4 =
                    fetchedAIQuiz.options[3]
                exerciseArr[pointer].correctOption =
                    fetchedAIQuiz.correctAnswer
            }

            animate = false
        }
    }
    
    var generateQuestionsWithAI: some View {
        VStack(spacing: 20) {
            Text("Generate Question With AI")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.top)
            
            Divider()
            
            VStack(alignment: .leading) {
                Text("Enter topics, keywords or paste text")
                    .fontWeight(.medium)
                
                TextEditor(text: $topicOfQuestion)
                    .frame(height: 100)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }
            
            Divider()
            
            HStack {
                Button {
                    questionWithAI = false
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
                    settingAIGeneratedResponseIntoTheScreen()
                    questionWithAI = false
                } label: {
                    Text("Generate")
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green, in: Capsule())
                }
            }
        }
        .padding()
    }

    func questionAndOptionsRow(index: Int) -> some View {
        VStack(spacing: 15) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Question \(index + 1)")
                    .fontWeight(.semibold)

                TextEditor(text: $exerciseArr[index].question)
                    .frame(height: 100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                    )

            }

            HStack {
                TextField("option 1", text: $exerciseArr[index].option1)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        exerciseArr[index].option1
                            == exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        exerciseArr[index].correctOption =
                            exerciseArr[index].option1
                    }
            }

            HStack {
                TextField("option 2", text: $exerciseArr[index].option2)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        exerciseArr[index].option2
                            == exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        exerciseArr[index].correctOption =
                            exerciseArr[index].option2
                    }
            }

            HStack {
                TextField("option 3", text: $exerciseArr[index].option3)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        exerciseArr[index].option3
                            == exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        exerciseArr[index].correctOption =
                            exerciseArr[index].option3
                    }
            }

            HStack {
                TextField("option 4", text: $exerciseArr[index].option4)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        exerciseArr[index].option4
                            == exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        exerciseArr[index].correctOption =
                            exerciseArr[index].option4
                    }
            }

        }
        .padding()
    }

    func addQuestionAndOption() {
        exerciseArr.append(ExerciseQuestionAnswerModel())
    }
}

#Preview {
    StudyMaterialsQuestionView(categoryId: "", subTopicId: "", quizzesId: "")
}
