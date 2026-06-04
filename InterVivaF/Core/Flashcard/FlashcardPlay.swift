//
//  FlashcardPlay.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/04/25.
//

import SwiftUI

struct FlashcardPlay: View {
    @State var tempData: [FlashcardQuestionAnswerModel] = [
        FlashcardQuestionAnswerModel(
            question: "What is Swift?",
            answer: "A high-level programming language"),
        FlashcardQuestionAnswerModel(
            question: "This is the second question?",
            answer: "This is the second answer"),
        FlashcardQuestionAnswerModel(
            question: "What is third question ?",
            answer: "this is the answer of the third question"),
        FlashcardQuestionAnswerModel(
            question: "What is Swift?",
            answer: "A high-level programming language"),
    ]
    @State var idx: Int = 0
    @State var showFlashcardCompletionView: Bool = false
    @State var studySet: StudySetModel?
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.2).ignoresSafeArea()

                VStack(spacing: 40) {
                    HStack {
                        ProgressView(
                            value: Double(idx + 1),
                            total: Double(tempData.count)
                        )
                        .progressViewStyle(
                            LinearProgressViewStyle(tint: .green))

                        Text("\(idx + 1) / \(tempData.count)")
                    }

                    CardView2(
                        tempData: $tempData[idx]
                    )

                    HStack {

                        Button {
                            idx -= 1
                        } label: {
                            Circle()
                                .fill(.white)
                                .frame(
                                    width: UIScreen.main.bounds.width / 7,
                                    height: UIScreen.main.bounds.width / 7
                                )
                                .overlay(
                                    Image(systemName: "chevron.left")
                                        .foregroundStyle(.black)
                                        .fontWeight(.semibold)
                                )
                        }
                        .disabled(idx == 0)

                        Spacer()

                        Button {
                            if idx == tempData.count - 1 {
                                showFlashcardCompletionView = true
                                print("This is the last and navigate")
                            } else {
                                idx += 1
                            }
                        } label: {
                            Circle()
                                .fill(.white)
                                .frame(
                                    width: UIScreen.main.bounds.width / 7,
                                    height: UIScreen.main.bounds.width / 7
                                )
                                .overlay(
                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(.black)
                                        .fontWeight(.semibold)
                                )
                        }
                    }

                }
                .padding()

                NavigationLink(
                    destination: FlashcardCompletionView(studySet: studySet),
                    isActive: $showFlashcardCompletionView
                ) {
                    EmptyView()
                }
            }

        }
    }
}

struct CardView2: View {
    @Binding var tempData: FlashcardQuestionAnswerModel
    var body: some View {
        ZStack {
            // Front View (Question)
            if !tempData.isFlipped {
                CardSideView2(text: tempData)
            } else {
                CardSideView2(text: tempData)
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))  // Back side flip
            }
        }
        .frame(height: UIScreen.main.bounds.height / 1.5)
        .frame(maxWidth: .infinity)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                tempData.isFlipped.toggle()
            }
        }
        .rotation3DEffect(
            .degrees(tempData.isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))  // Flip animation
    }
}

struct CardSideView2: View {
    var text: FlashcardQuestionAnswerModel

    var body: some View {
        ZStack {

            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white)

            VStack {
                Spacer()

                Text(text.isFlipped ? text.answer : text.question)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                Spacer()

                Text("Tap to see answers")
                    .font(.caption)
                    .foregroundStyle(.black.opacity(0.7))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 10)
                    .opacity(text.isFlipped ? 0 : 1)
                    .padding(.bottom)
            }
        }
    }
}

#Preview {
    FlashcardPlay()
}
