# T-Bird Sequential Turn Signal Controller (VHDL)

## Project Overview
[cite_start]This project implements a sequential turn signal controller for a Ford Thunderbird using a **Moore Finite State Machine (FSM)** in VHDL[cite: 765, 834]. [cite_start]Developed for **NJIT ECE 495 (Experiment 3)**, the design is targeted for the **Altera DE2-115 (Cyclone IV E)** FPGA board[cite: 763, 767, 768].

## Key Features
* [cite_start]**10-State Moore Machine**: Manages `IDLE`, sequential `Left` (3-stage buildup), sequential `Right` (3-stage buildup), alternating `Hazard` lights, and a `Brake` state[cite: 789, 802, 815, 829].
* [cite_start]**Priority Routing Logic**: Implements a safety hierarchy where the **Brake** overrides all signals, and **Hazard** overrides Turn Signals[cite: 816, 830, 837].
* [cite_start]**Immediate Response Logic**: The FSM monitors inputs at every clock cycle to allow for immediate turn-off or state preemption (e.g., hitting the Brake mid-sequence)[cite: 837].
* [cite_start]**Clock Division**: Utilizes the `lpm_counter` library to divide the 50MHz onboard oscillator (`PIN_Y2`) down to a human-visible frequency of ~1Hz[cite: 916, 923, 936, 940].



## Hardware Pin Assignments (DE2-115)
[cite_start]The following pins were assigned based on the DE2-115 hardware layout[cite: 331, 335, 955]:

| Signal Name | Hardware Component | FPGA Pin No. |
| :--- | :--- | :--- |
| `clk` | 50MHz Internal Clock | **PIN_Y2** |
| `left` | Slide Switch [SW6] | **PIN_AD26** |
| `right` | Slide Switch [SW0] | **PIN_AB28** |
| `hazard` | Slide Switch [SW3] | **PIN_AD27** |
| `brake` | Pushbutton [KEY1] | **PIN_N23** |
| `reset` | Slide Switch [SW17] | **PIN_Y23** |

### Output LEDs (Red)
* [cite_start]**Left Signals**: LEDR[6:4] (Pins **PIN_AD26, PIN_AC26, PIN_AB26**) [cite: 331, 335]
* [cite_start]**Right Signals**: LEDR[2:0] (Pins **PIN_AC27, PIN_AC28, PIN_AB28**) [cite: 331, 335]

## Development Environment
* [cite_start]**Language**: VHDL [cite: 765]
* [cite_start]**Software**: Altera Quartus II 13.1 (64-Bit) [cite: 75, 76]
* [cite_start]**Target Device**: Cyclone IV E - EP4CE115F29C7 [cite: 51, 44]

## How to Run
1. [cite_start]Open the project `state_machine.qpf` in Quartus II[cite: 70].
2. [cite_start]Ensure the Top-Level Entity is set correctly to `495Lab3`[cite: 70, 130].
3. [cite_start]Run **Analysis & Synthesis** to verify the VHDL logic[cite: 71, 96].
4. [cite_start]Assign pins using the **Pin Planner** according to the table above[cite: 72, 345].
5. [cite_start]Program the DE2-115 board using the **Programmer** tool[cite: 72, 106].
