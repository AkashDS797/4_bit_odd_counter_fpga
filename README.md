# 4-Bit Odd Counter on FPGA (Artix-7)

![FPGA](https://img.shields.io/badge/FPGA-Artix--7%20xc7a35tftg256--1-blue)
![EDA](https://img.shields.io/badge/Tool-Xilinx%20Vivado%202024.2-orange)
![HDL](https://img.shields.io/badge/HDL-Verilog-success)

A Verilog implementation of a synchronous 4-bit odd counter designed, synthesized, and implemented in **Xilinx Vivado 2024.2** targeting the **Artix-7 (`xc7a35tftg256-1`)** FPGA.

---

## Table of Contents

- [Overview](#overview)
- [Counting Sequence](#counting-sequence)
- [Project Structure](#project-structure)
- [Pinout & Hardware Mapping](#pinout--hardware-mapping)
- [Vivado Synthesis & Implementation Results](#vivado-synthesis--implementation-results)
- [Schematics & Floorplan](#schematics--floorplan)
- [How to Run in Vivado](#how-to-run-in-vivado)

---

## Overview

The `odd_counter4bit` module counts exclusively through 4-bit odd numbers (`1, 3, 5, 7, 9, 11, 13, 15`) and wraps back around to `1` (`4'b0001`). A parameterized clock divider slows down the high-frequency onboard clock so each step in the binary sequence is clearly visible on four LEDs.

- **Counting Sequence:** `0001` → `0011` → `0101` → `0111` → `1001` → `1011` → `1101` → `1111` → `0001`
- **Reset Behavior:** Synchronous active-high reset initializes `clk_count` to `0` and `led` to `4'b0001` (`1`).
- **Clock Divider:** Parameterized (`CLK_FREQ_HZ = 50_000_000`) to divide the board clock down to a human-visible rate.

> **Note on Clock Frequency:** The `.xdc` constraints file defines a `100 MHz` (`10 ns` period) system clock on pin `P10`, while the Verilog parameter `CLK_FREQ_HZ` defaults to `50_000_000`—resulting in a **0.5 second** interval between counts. Change `CLK_FREQ_HZ` to `100_000_000` for a 1-second step interval.

---

## Counting Sequence

| Step | Decimal | Binary (`led[3:0]`) |
| :---: | :---: | :---: |
| 1 | 1 | `0001` |
| 2 | 3 | `0011` |
| 3 | 5 | `0101` |
| 4 | 7 | `0111` |
| 5 | 9 | `1001` |
| 6 | 11 | `1011` |
| 7 | 13 | `1101` |
| 8 | 15 | `1111` |

After `1111` (`15`), the counter wraps back to `0001` (`1`).

---

## Project Structure

```text
4_bit_odd_counter_fpga/
├── src/
│   └── odd_counter4bit.v             # Verilog RTL source for the 4-bit odd counter
├── constraints/
│   └── odd_counter_constraints.xdc   # Vivado pin & clock constraints (Artix-7)
├── images/
│   ├── rtl_schematic.jpg             # RTL elaborated design schematic
│   ├── implemented_schematic.jpg     # Implemented design schematic & power report
│   └── device_layout.jpg             # FPGA device floorplan
└── README.md
```

---

## Pinout & Hardware Mapping

| Signal | Direction | FPGA Pin | I/O Standard | Board Component |
| :--- | :---: | :---: | :---: | :--- |
| `clk` | Input | `P10` | `LVCMOS33` | 100 MHz System Clock |
| `reset` | Input | `F4` | `LVCMOS33` | Slide Switch `SW0` |
| `led[0]` | Output | `F5` | `LVCMOS33` | LED 0 (LSB) |
| `led[1]` | Output | `G4` | `LVCMOS33` | LED 1 |
| `led[2]` | Output | `H3` | `LVCMOS33` | LED 2 |
| `led[3]` | Output | `J5` | `LVCMOS33` | LED 3 (MSB) |

---

## Vivado Synthesis & Implementation Results

| Metric | Value |
| :--- | :--- |
| **Target Device** | `xc7a35tftg256-1` (Artix-7) |
| **Elaborated Design** | 41 Cells, 6 I/O Ports, 113 Nets |
| **Implemented Design** | 55 Cells, 6 I/O Ports, 85 Nets |
| **Total On-Chip Power** | `0.188 W` |
| **Device Static Power** | `0.069 W` (36%) |
| **Junction Temperature** | `25.9°C` |
| **Ambient Temperature** | `25.0°C` |
| **Thermal Margin** | `59.1°C` (`12.1 W`) |
| **Effective θJA** | `4.9°C/W` |

---

## Schematics & Floorplan

### RTL Elaborated Schematic
![RTL Elaborated Schematic](images/rtl_schematic.jpg)

### Implemented Design Schematic
![Implemented Design Schematic](images/implemented_schematic.jpg)

### FPGA Device Floorplan
![FPGA Device Floorplan](images/device_layout.jpg)

---

## How to Run in Vivado

1. Clone this repository:
   ```bash
   git clone https://github.com/AkashDS797/4_bit_odd_counter_fpga.git
   ```
2. Open **Xilinx Vivado 2024.2** and create a new **RTL Project** targeting **`xc7a35tftg256-1`**.
3. Add [`src/odd_counter4bit.v`](src/odd_counter4bit.v) as a **Design Source**.
4. Add [`constraints/odd_counter_constraints.xdc`](constraints/odd_counter_constraints.xdc) as a **Constraints File**.
5. Run **Synthesis**, **Implementation**, and **Generate Bitstream**.
6. Open **Hardware Manager**, connect your Artix-7 FPGA board, and program the device with the generated `.bit` file.
