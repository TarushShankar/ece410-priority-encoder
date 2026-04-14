# ECE 410 — Priority Encoder Design (VHDL/FPGA)
**University of Alberta | Fall 2022**  
**Authors: Tarush Shankar, Paul Matichuk**

---

## Overview

This project implements priority encoders in VHDL using both **behavioral** and **structural** architectures, deployed and verified on a **Zybo Z7 FPGA** board. It was completed as part of ECE 410 (Digital Systems Design) at the University of Alberta.

The project covers three designs of increasing complexity:

| Part | Design | Architecture |
|------|--------|-------------|
| 1 | 3:2 Priority Encoder | Behavioral |
| 2-1 | 7:3 Priority Encoder | Behavioral |
| 2-2 | 7:3 Priority Encoder | Structural (using two 3:2 encoders) |

---

## What is a Priority Encoder?

A priority encoder takes multiple input signals and outputs the binary code of the highest-priority active input. If multiple inputs are asserted simultaneously, only the highest-priority one determines the output.

---

## Project Structure

```
priority_encoder/
├── part1/
│   ├── priority_encoder_3_2.vhd       # 3:2 encoder (behavioral)
│   └── priority_encoder_3_2_tb.vhd    # Testbench — exhaustive 8-combination test
│
├── part2_behavioral/
│   ├── priority_encoder_7_3.vhd       # 7:3 encoder (behavioral)
│   └── priority_encoder_7_3_tb.vhd    # Testbench — exhaustive 128-combination test
│
├── part2_structural/
│   ├── priority_encoder_7_3_simple.vhd    # 7:3 encoder built from two 3:2 encoders
│   └── priority_encoder_7_3_simple_tb.vhd # Testbench — exhaustive 128-combination test
│
└── constraints.xdc                    # Zybo Z7 FPGA pin mappings
```

---

## Design Details

### Part 1 — 3:2 Behavioral Encoder

Boolean expressions derived via Karnaugh map simplification:
```
Y1 = I2 + I1
Y0 = I2 + (I2' · I1' · I0)
```

Verified with all 8 input combinations in simulation and on hardware (Zybo Z7 switches/LEDs).

---

### Part 2-1 — 7:3 Behavioral Encoder

Boolean expressions:
```
Y2 = I6 + I5 + I4 + I3
Y1 = I6 + I5 + (I6'·I5'·I4'·I3'·(I2 + I1))
Y0 = I6 + I6'·I5'·(I4 + I4'·I3'·(I2 + I2'·I1'·I0))
```

Verified with all 128 input combinations via automated testbench incrementing `priority_in` every 10ns.

---

### Part 2-2 — 7:3 Structural Encoder

Built by composing two 3:2 encoders with glue logic:

```
upper_enable = I6 OR I5 OR I4 OR I3   (selector signal)
Y2 = upper_enable
Y1 = (NOT upper_enable AND lower_Y1) OR (upper_enable AND upper_Y1)
Y0 = (NOT upper_enable AND lower_Y0) OR (upper_enable AND upper_Y0)
```

- **Lower encoder** handles inputs I0–I2
- **Upper encoder** handles inputs I4–I6
- `upper_enable` acts as a mux selector between the two

This demonstrates how complex designs can be built hierarchically from simpler verified components — a core principle in digital design and verification.

---

## FPGA Hardware Mapping (Zybo Z7)

| Signal | Package Pin | Hardware |
|--------|------------|----------|
| priority_in[0] | G15 | Switch 0 |
| priority_in[1] | P15 | Switch 1 |
| priority_in[2] | W13 | Switch 2 |
| priority_in[3] | T16 | Switch 3 |
| priority_in[4] | K18 | Button 0 |
| priority_in[5] | P16 | Button 1 |
| priority_in[6] | K19 | Button 2 |
| priority_out[0] | M14 | LED 0 |
| priority_out[1] | M15 | LED 1 |
| priority_out[2] | G14 | LED 2 |

Verified on hardware: toggling Button 1 (I5) lights up LEDs 1 and 2 (output = `110` = 6), regardless of lower-priority inputs.

---

## Tools Used
- **Vivado Design Suite** — synthesis, simulation, implementation
- **Zybo Z7 FPGA board** — hardware verification
- **VHDL** — IEEE STD_LOGIC_1164

---

## Key Learnings
- Differences between behavioral and structural VHDL architectures
- K-map based Boolean logic simplification
- Writing exhaustive testbenches for combinational logic
- FPGA constraint file (XDC) pin mapping
- Hierarchical design: reusing verified components to build larger systems
