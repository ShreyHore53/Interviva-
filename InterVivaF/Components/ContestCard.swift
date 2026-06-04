//
//  ContestCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 15/01/25.
//

import SwiftUI

enum MeridiemOptions {
    case am
    case pm
    
    var description: String {
        switch self {
        case .am: return "AM"
        case .pm: return "PM"
        }
    }
}

enum DayOption {
    case sunday
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    
    var description: String {
        switch self {
        case .sunday: return "Sunday"
        case .monday: return "Monday"
        case .tuesday: return "Tuesday"
        case .wednesday: return "Wednesday"
        case .thursday: return "Thursday"
        case .friday: return "Friday"
        case .saturday: return "Saturday"
        }
    }
}

enum ContestOption {
    case biweeklyContest
    case weeklyContest
    
    var description: String {
        switch self {
        case .biweeklyContest: return "Biweekly Contest"
        case .weeklyContest: return "Weekly Contest"
        }
    }
    
    var imageName: String {
        switch self {
        case .biweeklyContest: return "biweeklyContest"
        case .weeklyContest: return "weeklyContest"
        }
    }
}

struct ContestCard: View {
    
    var contestTitle: ContestOption = .biweeklyContest
    var contestNumber : Int = 148
    var day : DayOption = .sunday
    var time: String = "8:00"
    var meridiem : MeridiemOptions = .am
    
    var body: some View {
        ZStack {
            Image(contestTitle.imageName)
                .resizable()
                .scaledToFit()
                .overlay(
                    LinearGradient(colors: [.black, .black.opacity(0.001), .black.opacity(0.001)], startPoint: .bottom, endPoint: .top)
                        .overlay(
                            VStack(alignment: .leading) {
                                Text("\(contestTitle.description) \(contestNumber)")
                                    .font(.title3)
                                    .fontWeight(.semibold)

                                Text("\(day.description) \(time) \(meridiem.description) GMT+5:30")
                                    .font(.footnote)
                                    .fontWeight(.medium)
                            }
                            .frame(height: 60)
                            .padding(.leading, 10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundStyle(.black)
                            .background(.white)
                            
                            , alignment: .bottom
                        )
                )
        }
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.5), radius: 7, x: 0, y: 2)
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        VStack {
            
            ContestCard(
                contestTitle: .weeklyContest,
                contestNumber: 165,
                day: .sunday,
                time: "8:40",
                meridiem: .am
            )
            
            ContestCard(
                contestTitle: .biweeklyContest,
                contestNumber: 459,
                day: .wednesday,
                time: "6:40",
                meridiem: .pm
            )
        }
        .padding()
    }
}
