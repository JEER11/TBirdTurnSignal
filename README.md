# T-Bird Sequential Turn Signal Controller (VHDL)

## Project Overview
This project implements a sequential turn signal controller for a Ford Thunderbird using a **Moore Finite State Machine (FSM)** in VHDL. Developed for **NJIT ECE 495 (Experiment 3)**, the design is targeted for the **Altera DE2-115 (Cyclone IV E)** FPGA board.

## Key Features
* **10-State Moore Machine**: Manages `IDLE`, sequential `Left` (3-stage buildup), sequential `Right` (3-stage buildup), alternating `Hazard` lights, and a `Brake` state.
* **Priority Routing Logic**: Implements a safety hierarchy where the **Brake** overrides all signals, and **Hazard** overrides Turn Signals.
* **Immediate Response Logic**: The FSM monitors inputs at every clock cycle to allow for immediate turn-off or state preemption (e.g., hitting the Brake mid-sequence).
* **Clock Division**: Utilizes the `lpm_counter` library to divide the 50MHz onboard oscillator (`PIN_Y2`) down to a human-visible frequency of ~1Hz.

## Hardware Pin Assignments (DE2-115)
The following pins were assigned based on the DE2-115 hardware layout:

| Signal Name | Hardware Component | FPGA Pin No. |
| :--- | :--- | :--- |
| `clk` | 50MHz Internal Clock | **PIN_Y2** |
| `left` | Slide Switch [SW6] | **PIN_AD26** |
| `right` | Slide Switch [SW0] | **PIN_AB28** |
| `hazard` | Slide Switch [SW3] | **PIN_AD27** |
| `brake` | Pushbutton [KEY1] | **PIN_N23** |
| `reset` | Slide Switch [SW17] | **PIN_Y23** |

### Output LEDs (Red)
* **Left Signals**: LEDR[6:4] (Pins **PIN_AD26, PIN_AC26, PIN_AB26**)
* **Right Signals**: LEDR[2:0] (Pins **PIN_AC27, PIN_AC28, PIN_AB28**)

## Development Environment
* **Language**: VHDL
* **Software**: Altera Quartus II 13.1 (64-Bit)
* **Target Device**: Cyclone IV E - EP4CE115F29C7

## How to Run
1. Open the project `state_machine.qpf` in Quartus II.
2. Ensure the Top-Level Entity is set correctly to `495Lab3`.
3. Run **Analysis & Synthesis** to verify the VHDL logic.
4. Assign pins using the **Pin Planner** according to the table above.
5. Program the DE2-115 board using the **Programmer** tool.
