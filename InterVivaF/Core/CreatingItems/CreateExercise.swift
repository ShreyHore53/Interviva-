//
//  CreateExercise.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import SwiftUI



struct CreateExercise: View {

   
    @StateObject var aiQuizViewModel = AIQuizViewModel()
    @State var animate = false
    @State var animate2 = false
    @Environment(\.dismiss) var dismiss
    @State var noOfExerciseNeeded: Int
    @State var topicOfExerceise: String
    @State var generateWithAi: Bool
    
    @State var saveExercisePopup = false
    @State var saveExerciseTextField: String = ""
    @State var studySet: StudySetModel
    
    @StateObject var vm = CreateExerciseViewModel()

    var body: some View {
        ZStack {
            VStack {

                VStack {
                    Text("Create Exercise")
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
                                var fetchedAIQuiz: AIQuiz? =
                                await aiQuizViewModel.fetchExercise(topic: topicOfExerceise)

                                if let fetchedAIQuiz = fetchedAIQuiz {
                                    var pointer = vm.exerciseArr.count - 1

                                    vm.exerciseArr[pointer].id = UUID().uuidString
                                    vm.exerciseArr[pointer].question =
                                        fetchedAIQuiz.question
                                    vm.exerciseArr[pointer].option1 =
                                        fetchedAIQuiz.options[0]
                                    vm.exerciseArr[pointer].option2 =
                                        fetchedAIQuiz.options[1]
                                    vm.exerciseArr[pointer].option3 =
                                        fetchedAIQuiz.options[2]
                                    vm.exerciseArr[pointer].option4 =
                                        fetchedAIQuiz.options[3]
                                    vm.exerciseArr[pointer].correctOption =
                                        fetchedAIQuiz.correctAnswer
                                }
                                
                                animate = false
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
                )

                ScrollView {
                    ForEach(0..<vm.exerciseArr.count, id: \.self) { idx in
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
                        saveExercisePopup = true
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
            isPresented: $saveExercisePopup,
            content: {
                saveExercise()
                    .presentationDetents([.fraction(0.4)])
                    .presentationDragIndicator(.visible)
            }
                
        )
        .onAppear() {
            if generateWithAi {
                animate = true
                Task {
                    var generated: [ExerciseQuestionAnswerModel] = []
                    
                    for _ in 0..<noOfExerciseNeeded {
                        var exercise: ExerciseQuestionAnswerModel = ExerciseQuestionAnswerModel()
                        
                        if let fetchedQuiz = await aiQuizViewModel.fetchExercise(topic: topicOfExerceise) {
                            exercise.id = UUID().uuidString
                            exercise.question = fetchedQuiz.question
                            exercise.option1 = fetchedQuiz.options[0]
                            exercise.option2 = fetchedQuiz.options[1]
                            exercise.option3 = fetchedQuiz.options[2]
                            exercise.option4 = fetchedQuiz.options[3]
                            exercise.correctOption = fetchedQuiz.correctAnswer
                            
                            generated.append(exercise)
                        }
                    }
                    
                    vm.exerciseArr = generated
                    animate = false
                }
            }
            
        }
    }
    
    func saveExercise() -> some View {
        VStack(spacing: 20) {
            Text("Save Exercise")
                .font(.title2)
                .fontWeight(.semibold)

            Divider()

            VStack(alignment: .leading) {
                Text("Exercise Title")
                    .fontWeight(.medium)

                TextField("title..", text: $saveExerciseTextField)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }

            Divider()

            HStack {
                Button {
                    saveExercisePopup = false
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
                        let exerciseListModel = ExerciseModel(
                            id: UUID().uuidString,
                            exerciseTitle: saveExerciseTextField,
                            exerciseTopic: studySet.subjectTitle,
                            subject: studySet.subject,
                            exerciseCount: 0,
                            totalViewed: 0,
                            studySetId: studySet.id ?? ""
                        )
                        
                        await vm.uploadExercise(exercise: exerciseListModel, questions: vm.exerciseArr)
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


    func addQuestionAndOption() {
        vm.exerciseArr.append(ExerciseQuestionAnswerModel())
    }

    func questionAndOptionsRow(index: Int) -> some View {
        VStack(spacing: 15) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Question \(index + 1)")
                    .fontWeight(.semibold)

                TextEditor(text: $vm.exerciseArr[index].question)
                    .frame(height: 100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                    )

            }

            HStack {
                TextField("option 1", text: $vm.exerciseArr[index].option1)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.exerciseArr[index].option1
                        == vm.exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.exerciseArr[index].correctOption =
                        vm.exerciseArr[index].option1
                    }
            }

            HStack {
                TextField("option 2", text: $vm.exerciseArr[index].option2)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.exerciseArr[index].option2
                        == vm.exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.exerciseArr[index].correctOption =
                        vm.exerciseArr[index].option2
                    }
            }

            HStack {
                TextField("option 3", text: $vm.exerciseArr[index].option3)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.exerciseArr[index].option3
                        == vm.exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.exerciseArr[index].correctOption =
                        vm.exerciseArr[index].option3
                    }
            }

            HStack {
                TextField("option 4", text: $vm.exerciseArr[index].option4)
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.exerciseArr[index].option4
                        == vm.exerciseArr[index].correctOption
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.exerciseArr[index].correctOption =
                        vm.exerciseArr[index].option4
                    }
            }

        }
        .padding()
    }
}

#Preview {
    CreateExercise(
        noOfExerciseNeeded: 4,
        topicOfExerceise: "Cyber Security",
        generateWithAi: false,
        studySet: StudySetModel(
            id: "",
            subjectTitle: "",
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
