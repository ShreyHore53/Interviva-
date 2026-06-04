//
//  ProgressTrackView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 11/02/25.
//

import SwiftUI

struct ProgressCircle: View {
    var actualProgress: Int
    @State private var progress: CGFloat = 0

    var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: 8)
                .foregroundStyle(.gray.opacity(0.2))
                .frame(width: 150, height: 150)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    Color.green,
                    style: StrokeStyle(lineWidth: 8, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .frame(width: 150, height: 150)
                .animation(.easeOut(duration: 1.5), value: progress)

            VStack {
                Text("\(actualProgress)")
                    .font(.system(size: 50))
                    .fontWeight(.bold)
                Text("/ 100")
                    .foregroundStyle(.gray.opacity(0.6))
            }
        }
        .padding()
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                progress = CGFloat(actualProgress) / 100
            }
        }
    }
}


#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        ProgressCircle(actualProgress: 5)
    }
}
