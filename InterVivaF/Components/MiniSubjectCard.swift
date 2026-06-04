//
//  MiniSubjectCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 15/01/25.
//

import SwiftUI

struct MiniSubjectCard: View {

    var subjectTitle: String = "Cell Membranes"
    var cardType: String = "cards"
    var count: Int = 12
    var onEllipsisPressed : (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(subjectTitle)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.leading)
                
                Spacer()

                Image(systemName: "ellipsis")
                    .rotationEffect(Angle(degrees: 90))
                    .foregroundStyle(.black.opacity(0.4))
                    .padding(.horizontal, 1)
                    .padding(.vertical, 10)
                    .background(.black.opacity(0.001))
                    .onTapGesture {
                        onEllipsisPressed?()
                    }
                    
            }
            
            Text("\(count) \(cardType)")
                .font(.footnote)
                .foregroundStyle(.black.opacity(0.4))
        }
        .padding()
        .background(.white)
        .cornerRadius(6)
    }
}

#Preview {
    ZStack {

        Color.gray.opacity(0.2).ignoresSafeArea()

        MiniSubjectCard()
    }
}
