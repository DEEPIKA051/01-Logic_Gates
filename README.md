# 01 - Logic Gates in Verilog HDL

A clean, beginner-friendly repository containing **Verilog HDL** implementations, testbenches, truth tables, and **GTKWave** simulation waveforms for fundamental digital logic gates.

Each gate is structured with its own RTL design file, testbench, and waveform screenshot so newcomers can easily understand how digital logic is written, simulated, and verified.

---

## 🛠️ Tools Used

| Tool | Purpose |
| :--- | :--- |
| **Verilog HDL** | Hardware description language used to design the logic gates |
| **Icarus Verilog (`iverilog` & `vvp`)** | Compiles and executes the Verilog simulations |
| **GTKWave** | Views signal waveforms from `.vcd` output files |
| **Visual Studio Code** | Code editor and integrated terminal |

---

## 📁 Folder Structure

```text
01-Logic_Gates/
├── rtl/                  # Verilog design (RTL) files
│   ├── and_gate.v
│   ├── or_gate.v
│   ├── nand_gate.v
│   ├── nor_gate.v
│   └── xor_gate.v
├── tb/                   # Testbench files for simulation
│   ├── and_gate_tb.v
│   ├── or_gate_tb.v
│   ├── nand_gate_tb.v
│   ├── nor_gate_tb.v
│   └── xor_gate_tb.v
├── waveforms/            # GTKWave simulation output screenshots
│   ├── and_gate.png
│   ├── or_gate.png
│   ├── nand_gate.png
│   ├── nor_gate.png
│   └── xor_gate.png
└── README.md             # Project documentation

⚡ Implemented Logic Gates
1. AND Gate
The output (y) is HIGH (1) only when both inputs (a and b) are HIGH (1).
 * Boolean Expression: y = a & b
 * Key Use: Enables a signal only when all conditions are met.
| a | b | y |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |
Waveform:

2. OR Gate
The output (y) is HIGH (1) if at least one of the inputs (a or b) is HIGH (1).
 * Boolean Expression: y = a | b
 * Key Use: Triggers an output when any input condition is active.
| a | b | y |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |
Waveform:

3. NAND Gate
A universal gate where the output (y) is LOW (0) only when both inputs (a and b) are HIGH (1).
 * Boolean Expression: y = ~(a & b)
 * Key Use: Can be combined to build any other digital logic gate.
| a | b | y |
|---|---|---|
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |
Waveform:

4. NOR Gate
A universal gate where the output (y) is HIGH (1) only when both inputs (a and b) are LOW (0).
 * Boolean Expression: y = ~(a | b)
 * Key Use: Can also be used to implement any other logic function.
| a | b | y |
|---|---|---|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |
Waveform:

5. XOR Gate (Odd Detector)
The output (y) is HIGH (1) when an odd number of inputs are HIGH (1).
 * Boolean Expression: y = a ^ b
 * Key Use: Parity checking, error detection, and the Sum bit in adders.
| a | b | y |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |
Waveform:

▶️ How to Simulate
Run these commands inside the 01-Logic_Gates folder in your terminal to compile, simulate, and view the waveforms:
AND Gate:
iverilog -o and_sim rtl/and_gate.v tb/and_gate_tb.v
vvp and_sim
gtkwave and_gate.vcd

OR Gate:
iverilog -o or_sim rtl/or_gate.v tb/or_gate_tb.v
vvp or_sim
gtkwave or_gate.vcd

NAND Gate:
iverilog -o nand_sim rtl/nand_gate.v tb/nand_gate_tb.v
vvp nand_sim
gtkwave nand_gate.vcd

NOR Gate:
iverilog -o nor_sim rtl/nor_gate.v tb/nor_gate_tb.v
vvp nor_sim
gtkwave nor_gate.vcd

XOR Gate:
iverilog -o xor_sim rtl/xor_gate.v tb/xor_gate_tb.v
vvp xor_sim
gtkwave xor_gate.vcd


