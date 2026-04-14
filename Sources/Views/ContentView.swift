import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = SudokuViewModel()
    
    var body: some View {
        ZStack {
            // Background
            Color(nsColor: .windowBackgroundColor)
                .ignoresSafeArea()
            
            if viewModel.showDifficultyPicker {
                DifficultySelectionView(viewModel: viewModel)
            } else {
                GameView(viewModel: viewModel)
            }
            
            // Completion overlay
            if viewModel.showCompletionEffect {
                CompletionOverlay(isPresented: $viewModel.showCompletionEffect)
            }
        }
    }
}
