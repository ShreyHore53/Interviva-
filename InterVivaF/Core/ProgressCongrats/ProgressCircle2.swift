//
//  ProgressCircle2.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/04/25.
//

import SwiftUI

struct ProgressCircle2: View {
    
    @State var progress = 0
    @State var actualProgress: Int
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: 8)
                .foregroundStyle(.gray.opacity(0.2))
                .frame(width: 150, height: 150)
                .overlay(
                    Circle()
                        .trim(from: 0, to: CGFloat(progress) / 100)
                        .stroke(
                            style: StrokeStyle(lineWidth: 8, lineCap: .square, lineJoin: .round)
                        )
                        .foregroundStyle(.green)
                        .rotationEffect(Angle(degrees: -90))
                        .frame(width: 150, height: 150)
                )
                
            VStack {
                Text("\(actualProgress)%")
                    .font(.system(size: 45))
                    .fontWeight(.bold)
            }
        }
        .padding()
        .onAppear() {
            withAnimation(.easeOut(duration: 2)) {
                progress = actualProgress
            }
        }
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        ProgressCircle2(actualProgress: 80)
    }
}
