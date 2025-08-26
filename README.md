# Tic Tac Toe Game on FPGA DE10-Lite

A fully playable Tic Tac Toe game implemented on a MAX DE10-Lite FPGA board using VHDL, featuring VGA display output and Arduino joystick control.

## 📋 Table of Contents
- [Features](#features)
- [Hardware Requirements](#hardware-requirements)
- [How to Play](#how-to-play)
- [Project Structure](#project-structure)
- [Installation & Setup](#installation--setup)
- [Technical Details](#technical-details)
- [Development Team](#development-team)
- [Known Issues](#known-issues)
- [Future Improvements](#future-improvements)

## ✨ Features

- **Interactive Gameplay**: Full Tic Tac Toe game with two-player support
- **VGA Display**: High-resolution graphics output (1280x1024) via VGA interface
- **Joystick Control**: Smooth cursor movement using Arduino joystick
- **Visual Feedback**: 
  - Red X symbols for Player 1
  - Blue squares for Player 2
  - Color-coded victory screens (Red/Blue/Green)
  - LED indicators for game outcomes
- **Game States**: Start screen, gameplay, victory/draw detection, and reset functionality

## 🔧 Hardware Requirements

- **FPGA Board**: Altera MAX DE10-Lite (MAX 10 chip)
- **Monitor**: VGA-compatible display (tested with Acer AL1716)
- **Input Device**: Arduino joystick module
- **Connections**:
  - VGA cable for display output
  - Joystick connected to ADC channels
  - On-board buttons and switches for game control

## 🎮 How to Play

1. **Start Game**: Press the first button on the FPGA board to begin
2. **Move Cursor**: Use the joystick to navigate between grid cells
3. **Make Move**: Press the second button to place your symbol
4. **Player Turns**:
   - Player 1: Red X symbols
   - Player 2: Blue square symbols
5. **Game End**: 
   - Victory: Screen changes to winner's color + LED indicator
   - Draw: Green screen + LED indicator
6. **New Game**: Set the first switch (SW0) to 1 to reset

## 📁 Project Structure

```
├── TRIS.bdf              # Top-level Block Design File
├── pl00.vhd              # Clock management and PLL configuration
├── vga_controller.vhd    # VGA signal generation and timing
├── joystick.vhd          # ADC interface for joystick input
├── game_logic.vhd        # Game state machine and logic
└── hw_image_generator.vhd # Graphics rendering and display
```

### Component Overview

- **PL00**: Manages clock signals and PLL (50MHz → 108MHz for VGA)
- **VGA Controller**: Handles VGA timing signals and display synchronization
- **Joystick**: ADC interface for reading analog joystick positions
- **Game Logic**: Finite State Machine implementing game rules and state transitions
- **HW Image Generator**: Renders grid, cursor, symbols, and background colors

## ⚙️ Installation & Setup

### Prerequisites
- Intel Quartus Prime (for VHDL compilation and FPGA programming)
- DE10-Lite board drivers

### Setup Steps
1. Clone/download the project files
2. Open `TRIS.bdf` in Quartus Prime
3. Configure VGA controller parameters for your specific monitor
4. Compile the project
5. Program the FPGA using the generated `.sof` file
6. Connect VGA display and joystick
7. Power on and enjoy!

### Monitor Configuration
The VGA controller is pre-configured for:
- **Resolution**: 1280x1024 pixels
- **Refresh Rate**: Monitor-dependent
- **Pixel Clock**: 108 MHz

For different monitors, modify the timing parameters in `vga_controller.vhd`.

## 🔧 Technical Details

### Clock Management
- **Input Clock**: 50 MHz (FPGA system clock)
- **VGA Clock**: 108 MHz (generated via PLL)
- **Logic Clock**: 10 Hz (for game state transitions)

### Game Logic Implementation
- **State Machine**: 10 states (S0-S9) representing game phases and grid positions
- **Move Validation**: Prevents moves in occupied cells
- **Win Detection**: Checks all 8 possible winning combinations
- **Draw Detection**: Identifies full grid without winner

### Graphics Rendering
- **Grid**: 3x3 cells (301x301 pixels each) with 17-pixel borders
- **Cursor**: Green square frame with 5-pixel thickness
- **Symbols**: Mathematical equations for X rendering, filled squares for Player 2
- **Color Coding**: RGB values for different game elements

## 👥 Development Team

**Master's Degree in Automation Engineering - Digital Programmable Systems**  
**Academic Year 2023/2024**

- **Creanza Vitantonio** (592913)
- **Lepore Giuseppe** (592882)  
- **Salamida Donato** (593806)

## ⚠️ Known Issues

1. **Circle Implementation**: Originally planned to use circles for Player 2, but FPGA computational limitations led to using squares instead
2. **Frequency Tuning**: Required multiple iterations to find optimal 10Hz frequency for smooth cursor movement
3. **Diagonal Movement**: Joystick prioritizes horizontal over vertical movement to prevent diagonal cursor jumps

## 🚀 Future Improvements

- **Score Tracking**: Use seven-segment displays to show game history
- **Welcome Screen**: Add "Press button to start" message
- **End Game Messages**: Display "Player X wins" or "Draw" text overlays
- **Enhanced Graphics**: Implement circle rendering with optimized algorithms
- **Sound Effects**: Add audio feedback for moves and game events
- **AI Player**: Single-player mode with computer opponent

## 📄 License

This project was developed for academic purposes as part of the Digital Programmable Systems course.

## 📞 Support

For technical questions or issues, please refer to the original project documentation or contact the development team through the academic institution.
