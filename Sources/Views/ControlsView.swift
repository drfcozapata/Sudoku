import SwiftUI

struct ControlsView: View {
    @ObservedObject var viewModel: SudokuViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            // Input mode toggle
            HStack(spacing: 12) {
                Text("Modo:")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
                
                Button {
                    viewModel.toggleInputMode()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: viewModel.inputMode.icon)
                        Text(viewModel.inputMode.label)
                    }
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(viewModel.inputMode == .pen ? Color.blue.opacity(0.2) : Color.orange.opacity(0.2))
                    )
                    .foregroundColor(viewModel.inputMode == .pen ? .blue : .orange)
                }
                .buttonStyle(.plain)
                
                Button("Borrar") {
                    viewModel.clearCell()
                }
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color.red.opacity(0.15))
                )
                .foregroundColor(.red)
                .buttonStyle(.plain)
            }
            
            // Number pad
            HStack(spacing: 8) {
                ForEach(1...9, id: \.self) { number in
                    NumberButton(
                        number: number,
                        isComplete: viewModel.isNumberComplete(for: number),
                        isBoardComplete: viewModel.isBoardComplete,
                        viewModel: viewModel
                    )
                }
            }
        }
        .padding(.horizontal)
    }
}

struct NumberButton: View {
    let number: Int
    let isComplete: Bool
    let isBoardComplete: Bool
    @ObservedObject var viewModel: SudokuViewModel
    
    var body: some View {
        Button {
            viewModel.enterNumber(number)
        } label: {
            Text("\(number)")
                .font(.system(size: 22, weight: .semibold, design: .rounded))
                .frame(width: 44, height: 44)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isComplete ? Color.green.opacity(0.2) : Color(nsColor: .controlBackgroundColor))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(isComplete ? Color.green.opacity(0.5) : Color.primary.opacity(0.2), lineWidth: 1)
                        )
                )
                .foregroundStyle(isComplete ? .green : .primary)
        }
        .buttonStyle(.plain)
        .keyboardShortcut(KeyEquivalent(Character(UnicodeScalar(number + 48)!)), modifiers: [])
        .disabled(isComplete || isBoardComplete)
    }
}
