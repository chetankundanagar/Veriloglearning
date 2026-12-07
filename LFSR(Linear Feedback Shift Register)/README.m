# 8-Bit Linear Feedback Shift Register (LFSR)

## Overview
This project implements an 8-bit Linear Feedback Shift Register (LFSR) using Verilog HDL.

An LFSR is a shift register that generates a sequence of pseudo-random binary bits using feedback logic. It is commonly used in digital systems for pseudo-random sequence generation, testing, and communication applications.

## Features
- 8-bit LFSR implementation.
- Asynchronous active-low reset.
- Programmable 8-bit seed value.
- Enable control for LFSR operation.
- Configurable feedback taps.
- Serial output generation.
- Valid signal to indicate output availability.

## Inputs
| Signal | Description |
|---|---|
| clock | Clock input |
| reset | Active-low asynchronous reset |
| enable | Enables LFSR operation |
| out_enable | Enables serial output generation |
| seed [7:0] | Initial LFSR value |

## Outputs
| Signal | Description |
|---|---|
| out | Serial output bit |
| valid | Indicates valid output data |

## Internal Signals
- LFSR: 8-bit shift register.
- Taps: Determines the feedback positions.
- feedback: Feedback bit generated using XOR logic.
- bits0_6: Detects whether LFSR[6:0] are all zero.

## Working Principle
1. When reset is activated, the LFSR is initialized with the seed value.
2. When enable is HIGH, the LFSR performs a shift operation.
3. Feedback logic generates the bit used in the next LFSR state.
4. The Taps parameter determines which register positions receive XOR feedback.
5. When out_enable is HIGH and enable is LOW, the register shifts one bit into the serial output.
6. The valid signal indicates that an output bit is available.

## Technologies Used
- Verilog HDL
- Xilinx Vivado
- RTL Simulation

## Applications
- Pseudo-random sequence generation.
- Built-In Self-Test (BIST).
- Digital circuit testing.
- Communication systems.
- Scrambling and data pattern generation.

## Project Type
Digital Design | Verilog HDL | Sequential Logic
