# RTL-Designs

![simulation](https://github.com/ishitavaid6/RTL-Designs/actions/workflows/sim.yml/badge.svg)

Basic digital building blocks in Verilog HDL, written in July 2026 while learning RTL design. Each folder has the design, a testbench and a Vivado waveform.

My larger, fully verified designs have their own repositories:
- **[sync-fifo](https://github.com/ishitavaid6/sync-fifo)**: synchronous FIFO with a self-checking reference-model testbench that found and fixed 3 design bugs.
- **[uart-apb](https://github.com/ishitavaid6/uart-apb)**: UART TX/RX with self-checking and loopback testbenches (APB wrapper in progress).

## Designs

| # | Design | Type | Folder |
|---|---|---|---|
| 01 | 8:3 encoder | combinational | [01_Encoder](01_Encoder) |
| 02 | 3-to-8 decoder | combinational | [02_Decoder](02_Decoder) |
| 03 | 4:1 multiplexer | combinational | [03_Multiplexer](03_Multiplexer) |
| 04 | 1:8 demultiplexer | combinational | [04_Demultiplexer](04_Demultiplexer) |
| 05 | 8:3 priority encoder (`casex`) | combinational | [05_Priority_Encoder](05_Priority_Encoder) |
| 06 | 4-bit comparator | combinational | [06_Comparator](06_Comparator) |
| 07 | 4-bit ALU | combinational | [07_4_bit_ALU](07_4_bit_ALU) |
| 08 | 4-bit up counter | sequential | [08_Up_Counter](08_Up_Counter) |
| 09 | 4-bit shift register | sequential | [09_Shift_register](09_Shift_register) |
| 10 | Synchronous FIFO | sequential | moved to [sync-fifo](https://github.com/ishitavaid6/sync-fifo) |
| 11 | UART TX/RX | sequential | moved to [uart-apb](https://github.com/ishitavaid6/uart-apb) |

## How to run

With Vivado: add the folder's design file as a source and its `_tb.v` file as the simulation top.

With [Icarus Verilog](https://steveicarus.github.io/iverilog/), all designs at once:

```bash
bash sim/run_all.sh
```

These testbenches apply stimulus and print the outputs for checking by eye or in the waveform; they are not self-checking. The script and the GitHub Actions badge confirm that every design compiles and runs to the end.
