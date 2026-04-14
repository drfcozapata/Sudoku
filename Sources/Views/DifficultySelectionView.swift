import SwiftUI

struct DifficultySelectionView: View {
    @ObservedObject var viewModel: SudokuViewModel
    
    var body: some View {
        VStack(spacing: 30) {
            // Title
            VStack(spacing: 8) {
                Text("🧩")
                    .font(.system(size: 64))
                Text("Sudoku")
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
                Text("Selecciona la dificultad")
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 60)
            
            // Difficulty buttons
            VStack(spacing: 16) {
                ForEach(SudokuDifficulty.allCases, id: \.self) { difficulty in
                    DifficultyButton(
                        difficulty: difficulty,
                        viewModel: viewModel
                    )
                }
            }
            .frame(maxWidth: 300)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct DifficultyButton: View {
    let difficulty: SudokuDifficulty
    @ObservedObject var viewModel: SudokuViewModel
    
    private var color: Color {
        switch difficulty {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        }
    }
    
    private var description: String {
        switch difficulty {
        case .easy: return "46 pistas"
        case .medium: return "36 pistas"
        case .hard: return "26 pistas"
        }
    }
    
    var body: some View {
        Button {
            viewModel.startNewGame(difficulty: difficulty)
        } label: {
            HStack {
                Text(difficulty.rawValue)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                Spacer()
                Text(description)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .opacity(0.8)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(color.opacity(0.15))
            .foregroundColor(color)
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }
}
