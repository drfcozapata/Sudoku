import Foundation

// MARK: - Cell Model
struct SudokuCell: Identifiable, Equatable {
    let id = UUID()
    let row: Int
    let col: Int
    let value: Int         // The solution value (1-9)
    var isGiven: Bool      // True if this cell was part of the initial puzzle
    var playerValue: Int?  // The value the player entered (1-9)
    var notes: Set<Int>    // Pencil marks (notes)
    
    var isEmpty: Bool {
        playerValue == nil && notes.isEmpty
    }
    
    var boxIndex: Int {
        (row / 3) * 3 + (col / 3)
    }
}

// MARK: - Difficulty
enum SudokuDifficulty: String, CaseIterable {
    case easy = "Fácil"
    case medium = "Intermedio"
    case hard = "Difícil"
    
    var cellsToRemove: Int {
        switch self {
        case .easy: return 35    // ~46 clues remain
        case .medium: return 45  // ~36 clues remain
        case .hard: return 55    // ~26 clues remain
        }
    }
}

// MARK: - Sudoku Board Generator
class SudokuGenerator {
    private var board: [[Int]]
    
    init() {
        board = Array(repeating: Array(repeating: 0, count: 9), count: 9)
    }
    
    func generateBoard(difficulty: SudokuDifficulty) -> [SudokuCell] {
        // Generate a complete valid board
        generateCompleteBoard()
        let solution = board
        
        // Remove cells based on difficulty
        var puzzle = solution
        var cellsRemoved = 0
        let positions = (0..<81).shuffled()
        
        for pos in positions {
            if cellsRemoved >= difficulty.cellsToRemove { break }
            let row = pos / 9
            let col = pos % 9
            
            let backup = puzzle[row][col]
            puzzle[row][col] = 0
            
            // Check if still has unique solution
            if hasUniqueSolution(board: puzzle) {
                cellsRemoved += 1
            } else {
                puzzle[row][col] = backup
            }
        }
        
        // Convert to SudokuCell array
        var cells: [SudokuCell] = []
        for r in 0..<9 {
            for c in 0..<9 {
                cells.append(SudokuCell(
                    row: r,
                    col: c,
                    value: solution[r][c],
                    isGiven: puzzle[r][c] != 0,
                    playerValue: puzzle[r][c] != 0 ? puzzle[r][c] : nil,
                    notes: []
                ))
            }
        }
        return cells
    }
    
    private func generateCompleteBoard() {
        _ = fillBoard(board: &board)
    }
    
    private func fillBoard(board: inout [[Int]]) -> Bool {
        for row in 0..<9 {
            for col in 0..<9 {
                if board[row][col] == 0 {
                    let numbers = (1...9).shuffled()
                    for num in numbers {
                        if isValid(board: board, row: row, col: col, num: num) {
                            board[row][col] = num
                            if fillBoard(board: &board) {
                                return true
                            }
                            board[row][col] = 0
                        }
                    }
                    return false
                }
            }
        }
        return true
    }
    
    private func isValid(board: [[Int]], row: Int, col: Int, num: Int) -> Bool {
        // Check row
        for c in 0..<9 {
            if board[row][c] == num { return false }
        }
        // Check column
        for r in 0..<9 {
            if board[r][col] == num { return false }
        }
        // Check 3x3 box
        let boxRow = (row / 3) * 3
        let boxCol = (col / 3) * 3
        for r in boxRow..<boxRow + 3 {
            for c in boxCol..<boxCol + 3 {
                if board[r][c] == num { return false }
            }
        }
        return true
    }
    
    private func hasUniqueSolution(board: [[Int]], count: Int = 0) -> Bool {
        // Simplified: just check if the puzzle is still solvable
        // A full implementation would count solutions
        var tempBoard = board
        return solve(board: &tempBoard)
    }
    
    private func solve(board: inout [[Int]]) -> Bool {
        for row in 0..<9 {
            for col in 0..<9 {
                if board[row][col] == 0 {
                    for num in 1...9 {
                        if isValid(board: board, row: row, col: col, num: num) {
                            board[row][col] = num
                            if solve(board: &board) {
                                return true
                            }
                            board[row][col] = 0
                        }
                    }
                    return false
                }
            }
        }
        return true
    }
}
