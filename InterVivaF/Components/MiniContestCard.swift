//
//  MiniContestCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 15/04/25.
//

import SwiftUI

struct MiniContestCard: View {
    @State var dayOption: DayOption = .saturday
    @State var contestOption: ContestOption = .biweeklyContest
    @State var meridiemOption: MeridiemOptions = .am
    @State var time: String = "8:00"
    @State var memberJoined: Int = 64
    
    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            
            Image(contestOption.imageName)
                .resizable()
                .scaledToFit()
            
            VStack(alignment: .leading, spacing: 5) {
                Text("\(contestOption.description)")
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Text("\(dayOption.description) \(time) \(meridiemOption.description) GMT +5:30")
                    .font(.caption)
                
                Spacer()
                
                HStack(spacing: 5) {
                    
                    Spacer()
                    
                    Image(systemName: "person.fill")
                    
                    Text("\(memberJoined) joined")
                        .font(.caption)
                }
                
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(width: ScreenSize.width * 0.90)
        .frame(height: ScreenSize.height * 0.15)
        .background(.white)
        .cornerRadius(5)
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        MiniContestCard()
            .padding()
    }
}
