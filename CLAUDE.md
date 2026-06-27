# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Run Instructions

### Requirements
- Qt 6.8.3 with MinGW 64-bit
- GCC 13.1+ (MinGW toolchain)

### Build Commands
```bash
# Remove UTF-8 BOM from .pro file first time
sed -i '1s/^\xEF\xBB\xBF//' ChessGame.pro

# Generate Makefile
qmake ChessGame.pro -spec win32-g++ CONFIG+=release

# Compile
mingw32-make -j4

# Copy executable and Qt DLLs
cp release/xiangqi.exe .
cp /c/Qt/6.8.3/mingw_64/bin/Qt6*.dll .

# Copy platform plugin
mkdir -p platforms
cp /c/Qt/6.8.3/mingw_64/plugins/platforms/qwindows.dll platforms/

# Run from project root (contains images)
./xiangqi.exe
```


## Architecture Overview

### Core Game Logic (Model Layer)
- **ChessBoard**: Data model holding 10x9 grid (QVector<QVector<ChessPiece>>)
  - Methods: getPiece/setPiece, movePiece, validation helpers
  - Maintains positions of generals (getRedGeneralPos/getBlackGeneralPos)
- **ChessGame**: Game engine and rules implementation
  - Move validation with pseudo-legal → legal filtering
  - Check/checkmate detection
  - Move history (RecordedMove with captured pieces)
  - Special rules: generals facing, river crossing for elephants/soldiers
- **ChessPiece**: Type/Color enums with piece-specific movement logic
  - Each piece type has dedicated move generation methods in ChessGame

### AI System
- **AI**: Minimax with alpha-beta pruning
  - Configurable search depth
  - Position value tables for each piece type
  - Move sorting for better alpha-beta performance
  - Evaluate() considers material and positional advantages

### GUI Layer (View/Controller)
- **MainWindow**: Game state manager and UI coordinator
  - Stacked widget: MainMenu → LocalTwoPlayer/PlayerVsAI
  - Manages AI thinking with delays for UX
  - Status updates and turn indicators
- **BoardWidget**: Custom QWidget for board rendering
  - Handles mouse events for piece selection/moves
  - Draws board grid, pieces, highlights, and legal move hints
  - Tracks selected piece and legal moves for visual feedback

### UI Resources
- 14 PNG images in /images (red/black × 7 piece types)
- Qt Resource System (resources.qrc) compiled into qrc_resources.cpp
- MOC (Meta-Object Compiler) generates signals/slots for Qt

### Testing
- test_*.cpp files contain standalone Qt components tests
- Main app compiled with -O2, tests typically use debug builds
- Debug output written to debug_log.txt via custom message handler

## Key Design Patterns
- MVC separation: ChessGame/ChessBoard (model) ↔ BoardWidget (view/controller) ↔ MainWindow (app state)
- Signal/Slot communication: BoardWidget::moveMade → MainWindow::onMoveMade
- Memento pattern: ChessBoard::clone/restore for undo functionality
- Strategy pattern: AI's evaluate() and minimax algorithms
- Resource loading via Qt Resource System for cross-platform deployment