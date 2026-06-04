//
//  AssistantsResponseCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 09/04/25.
//

import SwiftUI

struct AssistantsResponseCard: View {
    @State var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(text)
                .fixedSize(horizontal: false, vertical: true) // allow wrapping
            
            Divider()

            HStack(spacing: 15) {
                ForEach([
                    "hand.thumbsup",
                    "hand.thumbsdown",
                    "square.on.square",
                    "arrow.trianglehead.2.clockwise"
                ], id: \.self) { icon in
                    Button {} label: {
                        Image(systemName: icon)
                            .frame(width: 30, height: 30)
                            .background(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(Color.gray.opacity(0.6), lineWidth: 1)
                            )
                    }
                    .foregroundStyle(.black)
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.2), lineWidth: 0.5)
        )
        .fixedSize(horizontal: false, vertical: true) // 👈 LIMIT WIDTH
    }
}



#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        AssistantsResponseCard(text: "Hello!")
    }
}
