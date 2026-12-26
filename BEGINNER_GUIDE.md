# 🚀 Beginner's Guide: How to Start with Verilog HDL

Welcome! If you are completely new to Verilog and digital hardware design, this guide explains **what tools to use**, **how this project is organized**, and **how to get started**—step by step, without any overwhelming jargon.

---

## 🛠️ 1. What Tools to Use

You only need three free, lightweight tools on your laptop:

| Tool | What It Does |
| :--- | :--- |
| 💻 **Visual Studio Code** | A clean editor to write, organize, and manage your Verilog files. |
| ⚙️ **Icarus Verilog** | A free simulator that checks your Verilog code for errors and runs it. |
| 📊 **GTKWave** | A waveform viewer that lets you visually inspect input and output signals (`0`s and `1`s). |

> [!TIP]
> When installing **Icarus Verilog** on Windows, make sure to check the option to **add it to your system PATH**—it automatically installs **GTKWave** along with it!

---

## 📁 2. How This Project is Organized

Every logic gate in this repository is neatly divided into three folders:

* 🧩 **rtl** — Holds the main hardware design files (what the logic gate actually does).
* 🧪 **tb** — Holds the testbench files (the test inputs used to verify if the gate works properly).
* 📈 **waveforms** — Holds the simulation output files and waveform screenshots so you can visually confirm the results.

---

## ▶️ 3. How to Do Your First Simulation

Follow this simple 4-step workflow for any gate:

1. **Open the design** — Start by checking the gate's design file inside the **rtl** folder to understand its inputs and output.
2. **Check the testbench** — Look at the matching file in the **tb** folder to see what test combinations (`0`s and `1`s) are being applied.
3. **Compile and simulate** — Open the terminal inside VS Code, compile both the design and testbench files using Icarus Verilog, and run the simulation to generate a waveform file.
4. **View the waveform** — Open the generated waveform file in GTKWave, add the input and output signals to the viewer, and zoom to fit so you can verify the truth table visually.

---

## 🎯 4. Recommended Order to Practice

If you are learning from scratch, build and test the gates in this order:

1. **AND Gate**
2. **OR Gate**
3. **NOT Gate**
4. **NAND Gate**
5. **NOR Gate**
6. **XOR & XNOR Gates**

> [!NOTE]
> For detailed explanations, truth tables, Boolean expressions, and waveform results, please check each individual gate's files and the main **[README.md](README.md)**.

---

Take it one gate at a time, verify your waveforms carefully, and enjoy building digital hardware! 💡
