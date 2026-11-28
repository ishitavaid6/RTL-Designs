# 8:3 Encoder using Verilog HDL

## Overview
Designed and simulated an 8:3 combinational encoder in Verilog HDL. The design converts a one-hot input (8 inputs; input 0 is implied when `in[7:1]` is all zero) into its corresponding 3-bit binary output.

## Features
- Behavioral Verilog implementation
- Combinational logic design
- Separate testbench for verification
- Simulated using Xilinx Vivado
- Functional verification using waveform analysis

## Files

- `encoder.v` – RTL design
- `encoder_tb.v` – Testbench
- `waveform.png` – Simulation waveform

## Test Cases

| `in[7:1]` | `out[3:1]` |
|---|---|
|0000000|000 (input 0, or no input)|
|0000001|001|
|0000010|010|
|0000100|011|
|0001000|100|
|0010000|101|
|0100000|110|
|1000000|111|
|any other pattern (not one-hot)|000 (default)|

Input 0 has no wire of its own: when none of `in[7:1]` is high, the output is 000.

## Simulation Waveform

![Waveform](waveform.png)

## Tools Used
- Verilog HDL
- Xilinx Vivado
