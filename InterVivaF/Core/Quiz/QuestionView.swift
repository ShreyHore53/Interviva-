//
//  QuizView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 17/01/25.
//

import SwiftUI

struct QuestionView: View {

    var categoryId: String
    var subTopicId: String
    var quizzesId: String

    @State var questionArr: [Question] = []

    @State var currentQuestionIndex: Int = 0
    @State var selectedOption: String = ""
    @State var showPopup: Bool = false
    @State var popupMessage: String = ""
    @State var countOfCorrectedAnswer = 0
    @State var showProgressScreen: Bool = false
    @State var percentage: Double = 0.0
    
    @State var asQuiz: Bool
    
    @State var asExercise: Bool
    @State var exerciseArr: [ExerciseQuestionAnswerModel]?
    
    @State var studySet: StudySetModel?
    
    

    var body: some View {
        NavigationStack {
            VStack {
                if questionArr.count == 0 {
                    ProgressView()
                } else {
                    ZStack {
                        
                        Color.gray.opacity(0.1).ignoresSafeArea()
                        
                        VStack {
                            
                            progressBar
                            
                            questionSection
                            
                            Spacer()
                            
                            optionSection
                            
                        }
                        .padding()
                        
                        if showPopup {
                            popup
                        }
                    }
                }
                
                NavigationLink(
                    destination: CongratsView(
                        totalQuestions: questionArr.count,
                        correctAnswers: countOfCorrectedAnswer,
                        actualProgress: Int(percentage),
                        studySet: studySet
                    ),
                    isActive: $showProgressScreen
                ) {
                    EmptyView()
                }
            }
            .task {
                if asQuiz {
                    await fetchArrAsQuiz()
                }
                
                if asExercise {
                    await fetchArrAsExercise()
                }
            }
        }
    }

    var progressBar: some View {
        HStack {
            ProgressView(
                value: Double(currentQuestionIndex + 1),
                total: Double(questionArr.count)
            )
            .progressViewStyle(LinearProgressViewStyle(tint: .green))

            Text("\(currentQuestionIndex + 1) / \(questionArr.count)")
                .font(.footnote)
        }
        .padding(.bottom, 10)
    }

    func optionButton(optionText: String, optionNumber: Int, optionTint: Color)
        -> some View
    {
        HStack {
            Text("\(getCh(optionNumber: optionNumber)).  \(optionText)")
                .fontWeight(.medium)
                .multilineTextAlignment(.leading)

            Spacer()

            Image(systemName: "checkmark")
                .foregroundStyle(optionTint == .green ? .green : .clear)
        }
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 15)
        .background(.white)
        .cornerRadius(5)
        .overlay(
            RoundedRectangle(cornerRadius: 5)
                .stroke(lineWidth: 1.5)
                .fill(optionTint)
        )
    }

    func getCh(optionNumber: Int) -> Character {
        return Character(UnicodeScalar(65 + optionNumber)!)
    }

    func checkAnswer(selectedOption: String) {
        if selectedOption == questionArr[currentQuestionIndex].correctOption {
            popupMessage = "CORRECT"
            countOfCorrectedAnswer += 1
        } else {
            popupMessage = "WHOOPS"
        }

        withAnimation(.smooth) {
            showPopup = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.smooth) {
                
                if currentQuestionIndex == questionArr.count - 1 {
                    percentage = (Double(countOfCorrectedAnswer) / Double(questionArr.count)) * 100
                    
                    showPopup = false
                    self.selectedOption = ""
                    
                    print("percentage: \(percentage) and navigating the screen")
                    showProgressScreen = true
                } else {
                    showPopup = false
                    currentQuestionIndex += 1
                    self.selectedOption = ""
                }
                
                
            }
        }
    }

    var popup: some View {
        HStack {
            Image(
                systemName: popupMessage == "CORRECT"
                    ? "checkmark.circle.fill" : "xmark.circle.fill"
            )
            .font(.title2)
            .foregroundStyle(popupMessage == "CORRECT" ? .green : .red)
            Text("\(popupMessage)!")
        }
        .padding(.vertical)
        .padding(.horizontal)
        .background(.white)
        .cornerRadius(10)
        .offset(y: -60)
        .scaleEffect(0.85)
        .shadow(color: .gray.opacity(0.6), radius: 15.0, x: 0, y: 10)
    }

    var optionSection: some View {
        VStack(spacing: 15) {
            ForEach(
                Array(questionArr[currentQuestionIndex].options.enumerated()),
                id: \.element
            ) { index, option in
                Button {
                    selectedOption = option
                    checkAnswer(selectedOption: selectedOption)
                } label: {
                    optionButton(
                        optionText: option, optionNumber: index,
                        optionTint:
                            selectedOption == option
                            ? selectedOption
                                == questionArr[currentQuestionIndex]
                                .correctOption
                                ? .green
                                : .red
                            : (option
                                == questionArr[currentQuestionIndex]
                                .correctOption && showPopup == true)
                                ? .green
                                : .white
                    )
                    .foregroundStyle(.black)
                }
//                .disabled(currentQuestionIndex == questionArr.count - 1)
            }
        }
    }

    var questionSection: some View {
        VStack(alignment: .leading) {
            Text(questionArr[currentQuestionIndex].question)
                .font(.title)
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    func fetchArrAsQuiz() async {
        do {
            questionArr = try await QuizManager.shared.fetchQuestions(categoryId: categoryId, subTopicId: subTopicId, quizzesId: quizzesId)

            print("The size of the question arr is: \(questionArr.count)")
        } catch {
            print(
                "Error while fetching question arr: \(error.localizedDescription)"
            )
        }
    }
    
    func fetchArrAsExercise() async {
        guard let exerciseArr else { return }
        
        var tempArr: [Question] = []
        
        for ele in exerciseArr {
            tempArr.append(
                Question(
                    id: ele.id,
                    question: ele.question,
                    options: [ele.option1, ele.option2, ele.option3, ele.option4],
                    correctOption: ele.correctOption
                )
            )
        }
        
        questionArr = tempArr
    }

}

#Preview {
    QuestionView(
        categoryId: "",
        subTopicId: "",
        quizzesId: "",
        asQuiz: true,
        asExercise: false,
        studySet: StudySetModel(
            id: "",
            subjectTitle: "",
            flashcardCount: 0,
            exerciseCount: 0,
            accentColor: .red,
            caseType: .byYou,
            visiblity: .isPrivate,
            totalViewed: 0,
            showProgress: false,
            progress: 0.0,
            subject: "",
            recentFlashcardIds: [],
            recentExerciseIds: [],
            createdBy: ""
        )
    )
}
