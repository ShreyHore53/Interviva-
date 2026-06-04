//
//  PrizePositionCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 16/01/25.
//

import SwiftUI

struct PrizePositionCard: View {
    
    var position : String = "1st"
    var points : Int = 5000
    
    var body: some View {
        HStack {
            Text(position)
                .padding(.horizontal, 10)
            
            Spacer()
            
            HStack {
                Text("\(points)")
                
                InterVivaCoin()
                    .frame(width: 20, height: 20)
            }
            .padding(.horizontal, 10)
        }
        .padding(.vertical, 10)
        .background(.white)
        .cornerRadius(3)
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        PrizePositionCard()
    }
}
