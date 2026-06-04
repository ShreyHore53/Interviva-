//
//  ContestQuestionCreationView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 25/04/25.
//

import SwiftUI

struct ContestQuestionCreationView: View {

    @State var deadline: String
    @State var contestType: String
    @Environment(\.dismiss) var dismiss
    @State var animate = false
    @State var animate2 = false
    @StateObject var aiQuizViewModel = AIQuizViewModel()
    @State var topicOfQuestion: String = ""
    @State var questionWithAI: Bool = false
    @StateObject var vm = ContestQuestionCreationViewModel()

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
                    ForEach(0..<vm.questionArr.count, id: \.self) { idx in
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
                            
                            if contestType == "Weekly Contest" {
                                
                                await vm.deleteAllPreviousRegisteredUsersForWeeklyContest()
                                
                                await vm.deleteDeadlineForWeeklyContest()
                                
                                await vm.setDeadlineForWeeklyContest(deadline: deadline)
                                
                                await vm.deleteQuestionsForWeeklyContest()
                                
                                for ele in 0..<vm.questionArr.count {
                                    await vm.uploadQuestionsForWeeklyContest(
                                        questionModel: vm.questionArr[ele])

                                }
                                
                                await vm.deleteAllPreviousResponsesOfUsersForWeeklyContest()
                                
                                await WeeklyContestRewardSystem.shared.deleteCalculatedAnswersFromDatabase()
                            } else {
                                
                                await vm.deleteAllPreviousRegisteredUsersForBiweeklyContest()
                                
                                await vm.deleteDeadlineForBiWeeklyContest()
                                
                                await vm.setDeadlineForBiWeeklyContest(deadline: deadline)
                                
                                await vm.deleteQuestionsForBiWeeklyContest()
                                
                                for ele in 0..<vm.questionArr.count {
                                    await vm.uploadQuestionsForBiWeeklyContest(
                                        questionModel: vm.questionArr[ele])

                                }
                                
                                await vm.deleteAllPreviousResponsesOfUsersForBiweeklyContest()
                                
                                await BiweeklyContestRewardSystem.shared.deleteCalculatedAnswersFromDatabase()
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

    func settingAIGeneratedResponseIntoTheScreen() {
        animate = true
        Task {
            var fetchedAIQuiz: AIQuiz? =
                await aiQuizViewModel.fetchExercise(
                    topic: topicOfQuestion)

            if let fetchedAIQuiz = fetchedAIQuiz {
                var pointer = vm.questionArr.count - 1

                vm.questionArr[pointer].id = UUID().uuidString
                vm.questionArr[pointer].question = fetchedAIQuiz.question
                vm.questionArr[pointer].options = fetchedAIQuiz.options
                vm.questionArr[pointer].correctAnswer = fetchedAIQuiz.correctAnswer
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

                TextEditor(text: $vm.questionArr[index].question)
                    .frame(height: 100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                    )

            }

            HStack {
                TextField("option 1", text: $vm.questionArr[index].options[0])
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.questionArr[index].options[0]
                        == vm.questionArr[index].correctAnswer
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.questionArr[index].correctAnswer =
                            vm.questionArr[index].options[0]
                    }
            }

            HStack {
                TextField("option 2", text: $vm.questionArr[index].options[1])
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.questionArr[index].options[1]
                        == vm.questionArr[index].correctAnswer
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.questionArr[index].correctAnswer =
                            vm.questionArr[index].options[1]
                    }
            }

            HStack {
                TextField("option 3", text: $vm.questionArr[index].options[2])
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.questionArr[index].options[2]
                        == vm.questionArr[index].correctAnswer
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.questionArr[index].correctAnswer =
                            vm.questionArr[index].options[2]
                    }
            }

            HStack {
                TextField("option 4", text: $vm.questionArr[index].options[3])
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))

                Image(systemName: "checkmark.circle")
                    .font(.title)
                    .foregroundStyle(
                        vm.questionArr[index].options[3]
                        == vm.questionArr[index].correctAnswer
                            ? .green : .gray.opacity(0.4)
                    )
                    .onTapGesture {
                        vm.questionArr[index].correctAnswer =
                            vm.questionArr[index].options[3]
                    }
            }

        }
        .padding()
    }

    func addQuestionAndOption() {
        vm.questionArr.append(ContestQuestionAndSelectedOptionModel(id: UUID().uuidString))
    }
}

#Preview {
    ContestQuestionCreationView(deadline: "", contestType: "")
}
