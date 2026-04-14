# 🧩 Sudoku para macOS

Un juego de Sudoku limpio y minimalista para macOS, construido con Swift + SwiftUI.

## Características

- **3 niveles de dificultad:** Fácil, Intermedio y Difícil
- **Resaltado inteligente:** Al seleccionar una casilla, se sombrean la fila, columna y cuadro 3x3
- **Dos modos de escritura:**
  - ✏️ **Lápiz (firme):** Escribe el número principal en la casilla
  - 📝 **Borrador (notas):** Escribe números pequeños en las 9 subcasillas (1-9 distribuidos en grid 3x3)
- **Efectos de celebración:**
  - ✨ Cuando completas un cuadro 3x3 correcto
  - 🏆 Cuando completas todo el tablero con confetti y mensaje de éxito
- **Atajos de teclado:** Usa las teclas 1-9 para entrar números rápidamente

## Cómo abrir

### Opción 1: Abrir con Xcode
```bash
open /Users/drfcozapata/Sites/MacBook/Sudoku/Sudoku.xcodeproj
```
Luego presiona ▶️ Run o `Cmd+R`

### Opción 2: Compilar y ejecutar desde terminal
```bash
cd /Users/drfcozapata/Sites/MacBook/Sudoku
xcodebuild -scheme Sudoku -destination 'platform=macOS' build
open /Users/drfcozapata/Library/Developer/Xcode/DerivedData/Sudoku-*/Build/Products/Debug/Sudoku.app
```

## Controles

| Acción | Cómo |
|--------|------|
| Seleccionar casilla | Click en la casilla |
| Entrar número | Click en botón 1-9 o tecla correspondiente |
| Cambiar modo | Click en botón "Lápiz/Borrador" |
| Borrar casilla | Click en botón "Borrar" |
| Nuevo juego | Click en "Nuevo Juego" |

## Estructura del proyecto

```
Sudoku/
├── Sources/
│   ├── SudokuApp.swift              # Entry point
│   ├── Models/
│   │   └── SudokuModel.swift        # Board generator & cell model
│   ├── ViewModels/
│   │   └── SudokuViewModel.swift    # Game state & logic
│   └── Views/
│       ├── ContentView.swift                # Main view router
│       ├── DifficultySelectionView.swift    # Difficulty picker screen
│       ├── GameView.swift                   # Main game layout
│       ├── SudokuBoardView.swift            # 9x9 grid with highlighting
│       ├── ControlsView.swift               # Number pad & mode toggle
│       └── CompletionOverlay.swift          # Success animation
└── Sudoku.xcodeproj/
```

## Requisitos

- macOS 14.0 (Sonoma) o superior
- Xcode 15+ (para compilar)
