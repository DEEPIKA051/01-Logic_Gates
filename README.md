# 01 - Basic Logic Gates (Verilog HDL)

This repository contains RTL designs, testbenches, and simulation waveforms for basic digital logic gates implemented in Verilog HDL.

## 📁 Repository Structure

```text
01-Logic_Gates/
├── rtl/          # Verilog RTL design files
├── tb/           # Testbench files for functional verification
├── waveforms/    # Simulation waveform screenshots (GTKWave)
└── README.md
```

## ✅ Implemented Gates

| Gate | RTL File | Testbench File | Status |
| :--- | :--- | :--- | :--- |
| **AND Gate** | [`rtl/and_gate.v`](rtl/and_gate.v) | [`tb/and_gate_tb.v`](tb/and_gate_tb.v) | Completed |

## 📋 Truth Table

### AND Gate (`y = a & b`)

| `a` | `b` | `y` |
| :---: | :---: | :---: |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

## 🛠️ Tools Used

* **Editor:** Visual Studio Code (VS Code)
* **Simulator:** Icarus Verilog (`iverilog` & `vvp`)
* **Waveform Viewer:** GTKWave

## ▶️ How to Run Simulation

```bash
# 1. Compile RTL and Testbench
iverilog -o and_sim rtl/and_gate.v tb/and_gate_tb.v

# 2. Run Simulation
vvp and_sim

# 3. View Waveform in GTKWave
gtkwave and_gate.vcd
```

## 📊 Simulation Waveform

### AND Gate
![AND Gate Waveform](waveforms/and_gate.png)
