import SwiftUI

struct PartyEffect: View {
    @State private var confettiParticles: [Confetti] = []
    let colors: [Color] = [.red, .blue, .green, .yellow, .purple, .orange, .pink]

    var body: some View {
        ZStack {
            ForEach(confettiParticles) { confetti in
                Rectangle()
                    .fill(confetti.color)
                    .frame(width: confetti.width, height: confetti.height)
                    .rotationEffect(.degrees(confetti.rotation))
                    .position(confetti.position)
                    .animation(
                        Animation.linear(duration: confetti.duration),
                        value: confetti.position
                    )
            }
        }
        .onAppear {
            startConfetti()
        }
    }

    private func startConfetti() {
        for _ in 0..<60 { // Number of confetti pieces
            let width = CGFloat.random(in: 5...10)
            let height = CGFloat.random(in: 8...25)
            let xPosition = CGFloat.random(in: 0...UIScreen.main.bounds.width)
            let rotation = Double.random(in: 0...360)
            let duration = Double.random(in: 2...7)

            let confetti = Confetti(
                id: UUID(),
                position: CGPoint(x: xPosition, y: -500),
                width: width,
                height: height,
                color: colors.randomElement() ?? .red,
                rotation: rotation,
                duration: duration
            )

            confettiParticles.append(confetti)

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation {
                    if let index = self.confettiParticles.firstIndex(where: { $0.id == confetti.id }) {
                        self.confettiParticles[index].position.y = UIScreen.main.bounds.height + 50
                        self.confettiParticles[index].rotation += Double.random(in: 90...360)
                    }
                }
            }
        }
    }
}

struct Confetti: Identifiable {
    let id: UUID
    var position: CGPoint
    let width: CGFloat
    let height: CGFloat
    let color: Color
    var rotation: Double
    let duration: Double
}

#Preview{
    PartyEffect()
}
