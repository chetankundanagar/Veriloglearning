# 16-Bit ALU Design Using Verilog

## Overview
This project implements a 16-bit Arithmetic Logic Unit (ALU) using Verilog HDL. It performs arithmetic, logical, comparison, and shift operations based on a 4-bit function selector (ALU_FUN).

The project also includes a Verilog testbench to verify the functionality of the ALU through multiple test cases.

## Features
- 16-bit input operands (A and B).
- 4-bit ALU function selector.
- Arithmetic operations.
- Logical operations.
- Comparison operations.
- Shift operations.
- Status flag generation.
- Testbench-based functional verification.

## ALU Operations

| ALU_FUN | Operation |
|---|---|
| 0000 | Addition |
| 0001 | Subtraction |
| 0010 | Multiplication |
| 0011 | Division |
| 0100 | AND |
| 0101 | OR |
| 0110 | NAND |
| 0111 | NOR |
| 1000 | XOR |
| 1001 | XNOR |
| 1010 | Equal Comparison |
| 1011 | Greater Than Comparison |
| 1100 | Less Than Comparison |
| 1101 | Right Shift |
| 1110 | Left Shift |
| 1111 | Default Operation |

## Inputs
- A: 16-bit first operand.
- B: 16-bit second operand.
- ALU_FUN: 4-bit operation selector.
- clk: Clock input (currently unused).

## Outputs
- ALU_out: 16-bit ALU result.
- carry_flag: Carry status flag.
- arith_flag: Arithmetic operation flag.
- logic_flag: Logical operation flag.
- CMP_flag: Comparison operation flag.
- shift_flag: Shift operation flag.

## Testbench Verification

A dedicated Verilog testbench (ALU_16B_TB.v) is included to verify the ALU operations.

The testbench applies different input combinations and checks the expected outputs and status flags.

Verification includes:
- Addition with and without carry.
- Subtraction with and without borrow.
- Multiplication and division.
- AND, OR, NAND, NOR, XOR and XNOR.
- Equal, greater than and less than comparisons.
- Left and right shift operations.
- Default operation.

The testbench uses conditional statements to compare actual outputs with expected results and displays PASS or FAIL messages.

## Tools Used
- Verilog HDL
- Xilinx Vivado


## Implementation
The ALU is implemented using a combinational always @(*) block and a case statement to select the required operation based on ALU_FUN.

A separate testbench is used for functional verification through simulation.

## Future Improvements
- Improve shift operation implementation.
- Handle division-by-zero conditions.
- Verify carry and borrow conditions.
- Improve testbench coverage with additional input combinations.
- Implement clock-based operation if required.

## Author
Chetan Kundanagar

ECE Student | Aspiring RTL/VLSI Engineer
