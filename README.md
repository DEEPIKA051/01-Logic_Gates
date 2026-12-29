Indulo badges, quick summary table, neat formatting, and waveform links anni perfect ga set chesanu. Direct ga copy chesi nee README.md lo paste chesko:
# 01 - Logic Gates in Verilog HDL

![Language](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Viewer-GTKWave-orange)

A clean, beginner-friendly collection of fundamental digital logic gates designed, simulated, and verified using **Verilog HDL**, **Icarus Verilog**, and **GTKWave**.

Each gate includes its RTL design, testbench, truth table, and simulation waveform screenshot for easy learning and verification.

---

## Quick Overview

| Gate | Type | Boolean Expression | Key Behavior |
| :--- | :--- | :---: | :--- |
| **[AND Gate](#1-and-gate)** | Basic | `y = a & b` | Output is `1` only when all inputs are `1` |
| **[OR Gate](#2-or-gate)** | Basic | `y = a \| b` | Output is `1` if at least one input is `1` |
| **[NAND Gate](#3-nand-gate)** | Universal | `y = ~(a & b)` | Output is `0` only when all inputs are `1` |
| **[NOR Gate](#4-nor-gate)** | Universal | `y = ~(a \| b)` | Output is `1` only when all inputs are `0` |
| **[XOR Gate](#5-xor-gate-odd-detector)** | Derived | `y = a ^ b` | Output is `1` when an odd number of inputs are `1` |

---

## Tools Used

| Tool | Purpose |
| :--- | :--- |
| **Verilog HDL** | Hardware description language for designing the logic gates |
| **Icarus Verilog (`iverilog` & `vvp`)** | Compiles Verilog code and runs the simulation |
| **GTKWave** | Visualizes `.vcd` signal waveforms |
| **Visual Studio Code** | Code editor and integrated terminal |

---

## Folder Structure

```text
01-Logic_Gates/
├── rtl/                  # Verilog design (RTL) files
│   ├── and_gate.v
│   ├── or_gate.v
│   ├── nand_gate.v
│   ├── nor_gate.v
│   └── xor_gate.v
├── tb/                   # Testbench files
│   ├── and_gate_tb.v
│   ├── or_gate_tb.v
│   ├── nand_gate_tb.v
│   ├── nor_gate_tb.v
│   └── xor_gate_tb.v
├── waveforms/            # GTKWave simulation screenshots
│   ├── and_gate.png
│   ├── or_gate.png
│   ├── nand_gate.png
│   ├── nor_gate.png
│   └── xor_gate.png
└── README.md             # Project documentation
```

---

## Implemented Logic Gates

### 1. AND Gate
The output (`y`) is **HIGH (1)** only when both inputs (`a` and `b`) are **HIGH (1)**.

* **Boolean Expression:** `y = a & b`
* **Application:** Signal enabling and masking operations.

| a | b | y |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Waveform:**

![AND Gate Waveform](waveforms/and_gate.png)

---

### 2. OR Gate
The output (`y`) is **HIGH (1)** if at least one of the inputs (`a` or `b`) is **HIGH (1)**.

* **Boolean Expression:** `y = a | b`
* **Application:** Triggering an output when any input condition is active.

| a | b | y |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**Waveform:**

![OR Gate Waveform](waveforms/or_gate.png)

---

### 3. NAND Gate
A **universal gate** where the output (`y`) is **LOW (0)** only when both inputs (`a` and `b`) are **HIGH (1)**.

* **Boolean Expression:** `y = ~(a & b)`
* **Application:** Building block for implementing any digital logic circuit.

| a | b | y |
| :-: | :-: | :-: |
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Waveform:**

![NAND Gate Waveform](waveforms/nand_gate.png)

---

### 4. NOR Gate
A **universal gate** where the output (`y`) is **HIGH (1)** only when both inputs (`a` and `b`) are **LOW (0)**.

* **Boolean Expression:** `y = ~(a | b)`
* **Application:** Universal logic implementation and SR latches.

| a | b | y |
| :-: | :-: | :-: |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

**Waveform:**

![NOR Gate Waveform](waveforms/nor_gate.png)

---

### 5. XOR Gate (Odd Detector)
The output (`y`) is **HIGH (1)** when an **odd number** of inputs are **HIGH (1)**.

* **Boolean Expression:** `y = a ^ b`
* **Application:** Parity checkers, error detection, and the Sum bit in adders.

| a | b | y |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Waveform:**

![XOR Gate Waveform](waveforms/xor_gate.png)

---

## How to Simulate

Open your terminal inside the `01-Logic_Gates` directory and run the commands for any gate below:

**AND Gate**
```bash
iverilog -o and_sim rtl/and_gate.v tb/and_gate_tb.v
vvp and_sim
gtkwave and_gate.vcd
```

**OR Gate**
```bash
iverilog -o or_sim rtl/or_gate.v tb/or_gate_tb.v
vvp or_sim
gtkwave or_gate.vcd
```

**NAND Gate**
```bash
iverilog -o nand_sim rtl/nand_gate.v tb/nand_gate_tb.v
vvp nand_sim
gtkwave nand_gate.vcd
```

**NOR Gate**
```bash
iverilog -o nor_sim rtl/nor_gate.v tb/nor_gate_tb.v
vvp nor_sim
gtkwave nor_gate.vcd
```

**XOR Gate**
```bash
iverilog -o xor_sim rtl/xor_gate.v tb/xor_gate_tb.v
vvp xor_sim
gtkwave xor_gate.vcd
```

