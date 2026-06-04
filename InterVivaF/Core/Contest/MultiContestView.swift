//
//  MultiContestView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUI

struct MultiContestView: View {
    var body: some View {
        ZStack {
            Color.gray.opacity(0.1).ignoresSafeArea()
            VStack(spacing: 15) {
                NavigationLink {
                    WeeklyContest()
                } label: {
                    ContestCard(
                        contestTitle: .weeklyContest,
                        contestNumber: 25,
                        day: .sunday,
                        time: "8:00",
                        meridiem: .am
                    )
                }

                NavigationLink {
                    BiweeklyContest()
                } label: {
                    ContestCard(
                        contestTitle: .biweeklyContest,
                        contestNumber: 12,
                        day: .saturday,
                        time: "9:00",
                        meridiem: .am
                    )
                }
                
            }
            .navigationTitle("Contests")
        }
    }
}

#Preview {
    NavigationStack {
        MultiContestView()
    }
}
