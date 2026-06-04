//
//  ContestQuestionView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 17/04/25.
//

import SwiftUI

struct ContestQuestionView: View {
    @State var currentQuestionIndex: Int = 0
    @StateObject var vm = ContestQuestionViewModel()
    @State var contestOption: ContestOption
    
    var body: some View {
        NavigationStack {
            VStack {
                if vm.questionArr.count == 0 {
                    ProgressView()
                } else {
                    ZStack {
                        Color.gray.opacity(0.2).ignoresSafeArea()
                        
                        VStack {
                            progressBar
                            
                            questionSection
                            
                            Spacer()
                            
                            HStack {
                                
                                Button {
                                    currentQuestionIndex -= 1
                                } label: {
                                    Image(systemName: "chevron.left")
                                        .fontWeight(.semibold)
                                        .padding(20)
                                        .background(.white, in: Circle())
                                }
                                .disabled(currentQuestionIndex == 0)
                                
                                Spacer()
                                
                                Button {
                                    currentQuestionIndex += 1
                                } label: {
                                    Image(systemName: "chevron.right")
                                        .fontWeight(.semibold)
                                        .padding(20)
                                        .background(.white, in: Circle())
                                }
                                .disabled(currentQuestionIndex == vm.questionArr.count - 1)
                            }
                            
                            optionSection
                            
                            if (currentQuestionIndex == vm.questionArr.count - 1 && vm.questionArr[vm.questionArr.count - 1].selectedOption != "NA") {
                                Button {
                                    Task {
                                        if contestOption == .weeklyContest {
                                            await vm.submitWeeklyContest()
                                        } else {
                                            await vm.submitBiweeklyContest()
                                        }
                                        
                                    }
                                } label: {
                                    Text("Submit Contest")
                                        .foregroundStyle(.white)
                                        .fontWeight(.semibold)
                                        .padding()
                                        .background(.green)
                                        .cornerRadius(10)
                                }
                                .offset(y: 20)
                            }

                        }
                        .padding()
                        .animation(.default, value: currentQuestionIndex)
                    }
                }
            }
            .onAppear() {
                Task {
                    if contestOption == .weeklyContest {
                        await vm.fetchWeeklyContest()
                    } else {
                        await vm.fetchBiweeklyContest()
                    }
                    
                }
               
            }
        }
    }
    
    var progressBar: some View {
        HStack {
            ProgressView(
                value: Double(currentQuestionIndex + 1),
                total: Double(vm.questionArr.count)
            )
            .progressViewStyle(LinearProgressViewStyle(tint: .green))

            Text("\(currentQuestionIndex + 1) / \(vm.questionArr.count)")
                .font(.footnote)
        }
        .padding(.bottom, 10)
    }
    
    var questionSection: some View {
        VStack(alignment: .leading) {
            Text(vm.questionArr[currentQuestionIndex].question)
                .font(.title)
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
    
    var optionSection: some View {
        VStack(spacing: 15) {
            ForEach(
                Array(vm.questionArr[currentQuestionIndex].options.enumerated()),
                id: \.element
            ) { index, option in
                Button {
                    vm.questionArr[currentQuestionIndex].selectedOption = option
                } label: {
                    optionButton(
                        optionText: option, optionNumber: index,
                        optionTint: vm.questionArr[currentQuestionIndex].selectedOption == option ? .blue : .clear)
                    .foregroundStyle(.black)
                }
//                .disabled(currentQuestionIndex == questionArr.count - 1)
            }
        }
    }
}

#Preview {
    ContestQuestionView(contestOption: .biweeklyContest)
}
