//
//  MainVideoCallCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 17/04/25.
//

import SwiftUI

struct MainVideoCallCard: View {
    @State private var isAnimating = false

    var body: some View {
            ZStack {
                // Background blur/glass effect
                RoundedRectangle(cornerRadius: 25, style: .continuous)
                    .fill(.ultraThickMaterial)
                    .background(
                        RoundedRectangle(cornerRadius: 25, style: .continuous)
                            .stroke(
                                LinearGradient(
                                    colors: [Color.green.opacity(0.6), Color.green],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                    )
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)

                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(LinearGradient(
                                colors: [Color.green.opacity(0.6), Color.green],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(width: 60, height: 60)
                            .shadow(color: Color.green.opacity(0.3), radius: 8, x: 0, y: 4)
                            .scaleEffect(isAnimating ? 1.15 : 1.0)
                            .animation(.easeInOut(duration: 1.5).repeatForever(), value: isAnimating)

                        Image(systemName: "video.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30, height: 30)
                            .foregroundColor(.white)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Mock Interview")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)

                        Text("Start a 1-on-1 video session")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
                .padding()
            }
            .frame(height: 90)
            .padding(.horizontal)
            .onAppear {
                isAnimating = true
            }
    }
}


#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        MainVideoCallCard()
    }
}
