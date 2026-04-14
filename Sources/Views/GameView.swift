import SwiftUI

struct GameView: View {
    @ObservedObject var viewModel: SudokuViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            // Header with title and new game button
            HStack {
                Text("Sudoku - \(viewModel.difficulty.rawValue)")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
                Spacer()
                Button("Nuevo Juego") {
                    viewModel.showDifficultyPicker = true
                }
                .buttonStyle(.borderless)
                .foregroundColor(.blue)
            }
            .padding(.horizontal)
            
            // Sudoku Board
            SudokuBoardView(viewModel: viewModel)
            
            // Controls
            ControlsView(viewModel: viewModel)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
