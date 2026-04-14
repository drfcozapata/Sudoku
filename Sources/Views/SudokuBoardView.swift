import SwiftUI

struct SudokuBoardView: View {
    @ObservedObject var viewModel: SudokuViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            ForEach(0..<9, id: \.self) { row in
                SudokuRowView(
                    viewModel: viewModel,
                    row: row
                )
                if row < 8 {
                    // Row separator
                    if row == 2 || row == 5 {
                        Rectangle()
                            .fill(Color.primary.opacity(0.5))
                            .frame(height: 2)
                    } else {
                        Rectangle()
                            .fill(Color.primary.opacity(0.15))
                            .frame(height: 1)
                    }
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .frame(maxWidth: 500)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(nsColor: .controlBackgroundColor))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.primary.opacity(0.3), lineWidth: 2)
                )
        )
    }
}

struct SudokuRowView: View {
    @ObservedObject var viewModel: SudokuViewModel
    let row: Int
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<9, id: \.self) { col in
                let index = row * 9 + col
                let cell = viewModel.cells[index]
                let isSelected = viewModel.selectedCellIndex == index && !viewModel.isBoardComplete
                
                // Determine highlighting (disabled when board is complete)
                let isHighlighted = !viewModel.isBoardComplete &&
                    viewModel.selectedCellIndex != nil && (
                        viewModel.cells[viewModel.selectedCellIndex!].row == row ||
                        viewModel.cells[viewModel.selectedCellIndex!].col == col
                    )
                
                let isSameValue = !viewModel.isBoardComplete &&
                    viewModel.selectedCellIndex != nil &&
                    viewModel.cells[viewModel.selectedCellIndex!].playerValue != nil &&
                    viewModel.cells[viewModel.selectedCellIndex!].playerValue == cell.playerValue &&
                    cell.playerValue != nil
                
                SudokuCellView(
                    cell: cell,
                    isSelected: isSelected,
                    isHighlighted: isHighlighted,
                    isSameValue: isSameValue,
                    isBoxCompleted: viewModel.completedBoxes.contains(cell.boxIndex),
                    showBoxEffect: viewModel.showBoxCompletionIndex == cell.boxIndex
                )
                .onTapGesture {
                    if !viewModel.isBoardComplete {
                        viewModel.selectCell(at: index)
                    }
                }
                
                if col < 8 {
                    // Column separator
                    if col == 2 || col == 5 {
                        Rectangle()
                            .fill(Color.primary.opacity(0.5))
                            .frame(width: 2)
                    } else {
                        Rectangle()
                            .fill(Color.primary.opacity(0.15))
                            .frame(width: 1)
                    }
                }
            }
        }
    }
}

struct SudokuCellView: View {
    let cell: SudokuCell
    let isSelected: Bool
    let isHighlighted: Bool
    let isSameValue: Bool
    let isBoxCompleted: Bool
    let showBoxEffect: Bool

    var body: some View {
        ZStack {
            // Background
            backgroundColor

            // Content
            if cell.isGiven {
                // Given number (from puzzle)
                Text("\(cell.value)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
            } else if let playerValue = cell.playerValue {
                // Player's number - show if correct or not
                Text("\(playerValue)")
                    .font(.system(size: 28, weight: .regular, design: .rounded))
                    .foregroundColor(playerValue == cell.value ? .blue : .red)
            } else if !cell.notes.isEmpty {
                // Pencil notes in 3x3 subgrid layout
                NotesView(notes: cell.notes)
            } else {
                // Empty cell - needs content to be tappable
                Spacer()
            }

            // Box completion effect
            if showBoxEffect {
                BoxCompletionEffect()
            }
        }
        .contentShape(Rectangle())
        .overlay(
            RoundedRectangle(cornerRadius: 2)
                .stroke(borderColor, lineWidth: isSelected ? 3 : 1)
        )
    }
    
    private var backgroundColor: Color {
        if isSelected {
            return .blue.opacity(0.3)
        } else if isSameValue {
            return .blue.opacity(0.15)
        } else if isHighlighted {
            return Color(nsColor: .selectedContentBackgroundColor).opacity(0.15)
        } else {
            return .clear
        }
    }
    
    private var borderColor: Color {
        if isSelected {
            return .blue
        }
        return .clear
    }
}

struct NotesView: View {
    let notes: Set<Int>

    var body: some View {
        VStack(spacing: 0) {
            ForEach(0..<3, id: \.self) { noteRow in
                HStack(spacing: 0) {
                    ForEach(0..<3, id: \.self) { noteCol in
                        let number = noteRow * 3 + noteCol + 1
                        Text(notes.contains(number) ? "\(number)" : "")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .frame(maxHeight: .infinity)
            }
        }
        .padding(2)
        .allowsHitTesting(false)
    }
}

struct BoxCompletionEffect: View {
    @State private var scale: CGFloat = 0.8
    @State private var opacity: Double = 0
    
    var body: some View {
        Circle()
            .fill(.green.opacity(0.3))
            .scaleEffect(scale)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeOut(duration: 0.5)) {
                    scale = 1.5
                    opacity = 1
                }
                withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                    opacity = 0
                }
            }
    }
}
