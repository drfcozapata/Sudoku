import Foundation
import SwiftUI

// MARK: - Input Mode
enum InputMode {
    case pen   // Firm number input
    case pencil  // Pencil notes
    
    var icon: String {
        switch self {
        case .pen: return "pencil.tip"
        case .pencil: return "pencil"
        }
    }
    
    var label: String {
        switch self {
        case .pen: return "Lápiz"
        case .pencil: return "Borrador"
        }
    }
}

// MARK: - Game State
@MainActor
class SudokuViewModel: ObservableObject {
    @Published var cells: [SudokuCell] = []
    @Published var selectedCellIndex: Int? = nil
    @Published var inputMode: InputMode = .pen
    @Published var difficulty: SudokuDifficulty = .easy
    @Published var showDifficultyPicker = true
    @Published var completedBoxes: Set<Int> = []  // Track completed 3x3 boxes
    @Published var showCompletionEffect = false
    @Published var showBoxCompletionIndex: Int? = nil
    
    var solution: [Int] = []
    
    private var generator = SudokuGenerator()
    
    // MARK: - Computed Properties
    var selectedCell: SudokuCell? {
        guard let index = selectedCellIndex else { return nil }
        return cells[index]
    }
    
    var isBoardComplete: Bool {
        cells.allSatisfy { $0.playerValue == $0.value }
    }
    
    // Count correct placements per number (1-9)
    func countCorrect(for number: Int) -> Int {
        cells.filter { $0.playerValue == number && $0.value == number }.count
    }
    
    // Check if all 9 occurrences of a number are correctly placed
    func isNumberComplete(for number: Int) -> Bool {
        countCorrect(for: number) == 9
    }
    
    // MARK: - Start New Game
    func startNewGame(difficulty: SudokuDifficulty) {
        self.difficulty = difficulty
        cells = generator.generateBoard(difficulty: difficulty)
        solution = cells.map { $0.value }
        selectedCellIndex = nil
        completedBoxes = []
        showDifficultyPicker = false
        showCompletionEffect = false
    }
    
    // MARK: - Cell Selection
    func selectCell(at index: Int) {
        selectedCellIndex = index
    }
    
    // MARK: - Number Input
    func enterNumber(_ number: Int) {
        guard let selectedIndex = selectedCellIndex else { return }
        guard !cells[selectedIndex].isGiven else { return }
        
        if inputMode == .pen {
            // Firm number - clear notes
            cells[selectedIndex].playerValue = number
            cells[selectedIndex].notes = []
            
            // Check if any 3x3 box just completed
            checkBoxCompletion(for: selectedIndex)
            
            // Check if board is complete
            if isBoardComplete {
                showCompletionEffect = true
            }
        } else {
            // Pencil mode - toggle note
            if cells[selectedIndex].playerValue != nil {
                // If there's a firm number, don't add notes
                return
            }
            if cells[selectedIndex].notes.contains(number) {
                cells[selectedIndex].notes.remove(number)
            } else {
                cells[selectedIndex].notes.insert(number)
            }
        }
    }
    
    // MARK: - Clear Cell
    func clearCell() {
        guard let selectedIndex = selectedCellIndex else { return }
        guard !cells[selectedIndex].isGiven else { return }
        
        cells[selectedIndex].playerValue = nil
        cells[selectedIndex].notes = []
    }
    
    // MARK: - Toggle Input Mode
    func toggleInputMode() {
        inputMode = inputMode == .pen ? .pencil : .pen
    }
    
    // MARK: - Box Completion Check
    private func checkBoxCompletion(for cellIndex: Int) {
        let cell = cells[cellIndex]
        let boxIndex = cell.boxIndex
        
        // Get all cells in this box
        let boxStartRow = (boxIndex / 3) * 3
        let boxStartCol = (boxIndex % 3) * 3
        
        var boxCells: [SudokuCell] = []
        for r in boxStartRow..<boxStartRow + 3 {
            for c in boxStartCol..<boxStartCol + 3 {
                let idx = r * 9 + c
                boxCells.append(cells[idx])
            }
        }
        
        // Check if all cells in box have correct values
        let isComplete = boxCells.allSatisfy { $0.playerValue == $0.value }
        
        if isComplete && !completedBoxes.contains(boxIndex) {
            completedBoxes.insert(boxIndex)
            showBoxCompletionEffect(index: boxIndex)
        }
    }
    
    private func showBoxCompletionEffect(index: Int) {
        showBoxCompletionIndex = index
        // Reset after animation
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            if self.showBoxCompletionIndex == index {
                self.showBoxCompletionIndex = nil
            }
        }
    }
    
    // MARK: - Check Cell Correctness
    func isCorrect(for cell: SudokuCell) -> Bool? {
        guard let playerValue = cell.playerValue else { return nil }
        return playerValue == cell.value
    }
}
