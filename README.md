# 01 - Logic Gates in Verilog HDL

This repository contains beginner-friendly Verilog HDL implementations, testbenches, and simulation waveforms for fundamental digital logic gates.

## 🛠️ Tools Used
* **HDL:** Verilog
* **Simulator:** Icarus Verilog (`iverilog` & `vvp`)
* **Waveform Viewer:** GTKWave
* **Editor:** Visual Studio Code

---

## 📁 Folder Structure
```text
01-Logic_Gates/
├── rtl/
│   ├── and_gate.v
│   └── or_gate.v
├── tb/
│   ├── and_gate_tb.v
│   └── or_gate_tb.v
├── waveforms/
│   ├── and_gate.png
│   ├── or_gate.png
│   └── or_gate.vcd
└── README.md
```

---

## ⚡ Implemented Logic Gates

### 1. AND Gate
The output (`y`) is **HIGH (1)** only when both inputs (`a` and `b`) are **HIGH (1)**.

* **Boolean Expression:** `y = a & b`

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

| a | b | y |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**Waveform:**
![OR Gate Waveform](waveforms/or_gate.png)

---

## ▶️ How to Simulate

Run the following commands in your terminal to compile, simulate, and view the waveforms:

**For AND Gate:**
```bash
iverilog -o and_sim rtl/and_gate.v tb/and_gate_tb.v
vvp and_sim
gtkwave waveforms/and_gate.vcd
```

**For OR Gate:**
```bash
iverilog -o or_sim rtl/or_gate.v tb/or_gate_tb.v
vvp or_sim
gtkwave waveforms/or_gate.vcd
```
