import SwiftUI

struct CompletionOverlay: View {
    @Binding var isPresented: Bool
    @State private var scale: CGFloat = 0
    @State private var rotation: Double = 0
    @State private var showConfetti = false
    
    var body: some View {
        ZStack {
            // Dimmed background
            Color.black.opacity(0.5)
                .ignoresSafeArea()
                .onTapGesture {
                    isPresented = false
                }

            // Confetti particles (behind the card)
            if showConfetti {
                ConfettiView()
            }

            // Success message (on top)
            VStack(spacing: 20) {
                // Trophy animation
                Text("🏆")
                    .font(.system(size: 80))
                    .scaleEffect(scale)
                    .rotationEffect(.degrees(rotation))

                Text("¡Felicidades!")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)

                Text("Completaste el Sudoku")
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)

                Button("Continuar") {
                    isPresented = false
                }
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .padding(.horizontal, 32)
                .padding(.vertical, 12)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.top, 10)
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(nsColor: .windowBackgroundColor))
                    .shadow(radius: 20)
            )
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                scale = 1
                rotation = 360
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                showConfetti = true
            }
        }
    }
}

struct ConfettiView: View {
    @State private var particles: [ConfettiParticle] = []
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(particles) { particle in
                    Circle()
                        .fill(particle.color)
                        .frame(width: particle.size, height: particle.size)
                        .position(x: particle.x, y: particle.y)
                        .opacity(particle.opacity)
                }
            }
            .allowsHitTesting(false)
            .onAppear {
                createParticles(in: geometry.size)
            }
        }
    }
    
    private func createParticles(in size: CGSize) {
        var newParticles: [ConfettiParticle] = []
        for _ in 0..<50 {
            newParticles.append(ConfettiParticle(width: size.width))
        }
        particles = newParticles
        
        // Animate each particle
        for i in particles.indices {
            withAnimation(.easeOut(duration: Double.random(in: 1.5...3)).delay(Double.random(in: 0...0.5))) {
                particles[i].y = size.height + 50
                particles[i].opacity = 0
            }
        }
    }
}

struct ConfettiParticle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat = -20
    var size: CGFloat
    let color: Color
    var opacity: Double = 1
    
    init(width: CGFloat) {
        self.x = CGFloat.random(in: 0...width)
        self.size = CGFloat.random(in: 6...12)
        self.color = [Color.red, .blue, .green, .yellow, .orange, .purple, .pink].randomElement()!
    }
}
