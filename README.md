# 4-Bit ALU Design and Verification

## Overview
A 4-bit Arithmetic Logic Unit (ALU) designed in Verilog HDL and verified 
using a self-checking testbench in AMD Vivado 2025.2.

## Operations Supported
| Opcode | Operation    |
|--------|-------------|
| 000    | ADD         |
| 001    | SUB         |
| 010    | AND         |
| 011    | OR          |
| 100    | XOR         |
| 101    | NOT A       |
| 110    | Shift Left  |
| 111    | Shift Right |

## Output Flags
- **Carry** — High when addition overflows 4 bits
- **Zero** — High when result is 0000

## Verification Results
- Total Test Vectors: 18
- Result: 18 PASSED | 0 FAILED

## Tools Used
- Language: Verilog HDL
- Simulator: AMD Vivado 2025.2
- Target Device: Artix-7 (xc7a12ticsg325-1L)

## Files
- alu.v — RTL design module
- alu_tb.v — Self-checking testbench
