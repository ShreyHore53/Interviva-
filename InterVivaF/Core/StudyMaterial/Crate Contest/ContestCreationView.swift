//
//  ContestCreationScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 25/04/25.
//

import SwiftUI

struct ContestCreationView: View {
    @State private var deadline: Date = Date()
    @State var contestType: String = "Weekly Contest"
    
    private var formattedDeadline: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: deadline)
    }

    var body: some View {
        NavigationStack {
            Form {
                
                Section(header: Text("Contest Type")) {
                    Menu {
                        Button {
                            contestType = "Weekly Contest"
                        } label: {
                            Text("Weekly Contest")
                        }
                        
                        Button {
                            contestType = "Bi-Weekly Contest"
                        } label: {
                            Text("Bi-Weekly Contest")
                        }

                    } label: {
                        Text("Select Contest Type: \(contestType)")
                            .font(.headline)
                            .multilineTextAlignment(.leading)
                    }
                }
                
                Section(header: Text("Distribute Rewards")) {
                    Button {
                        Task {
                            if contestType == "Weekly Contest" {
                                await WeeklyContestRewardSystem.shared.calculateNumberOfCorrectAnswers()
                                await WeeklyContestRewardSystem.shared.sortOnTheBasisOfScore()
                            } else {
                                await BiweeklyContestRewardSystem.shared.calculateNumberOfCorrectAnswers()
                                await BiweeklyContestRewardSystem.shared.sortOnTheBasisOfScore()
                            }
                        }
                    } label: {
                        Text("Send Rewards")
                    }

                }
                
                Section(header: Text("Contest Registration Deadline")) {
                    DatePicker(
                        "Select Deadline",
                        selection: $deadline,
                        in: Date()..., // prevents past dates
                        displayedComponents: [.date, .hourAndMinute]
                    )
                    .datePickerStyle(GraphicalDatePickerStyle()) // or use Compact if you prefer
                }

                Section {
                    Text("Selected Deadline: \(formattedDeadline)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Text("*Contest will also starts in the same time.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Section {
                    NavigationLink {
                        ContestQuestionCreationView(deadline: formattedDeadline, contestType: contestType)
                    } label: {
                        Text("Add Questions")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    }

                }
            }
            .navigationTitle("Create Contest")
            .scrollIndicators(.hidden)
        }
    }
}


#Preview {
    ContestCreationView()
}
