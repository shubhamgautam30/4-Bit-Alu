# 4-Bit ALU (Arithmetic Logic Unit)

## 🛠 Description
This project implements a simple 4-bit ALU in Verilog that can perform 8 operations:
- Addition
- Subtraction
- AND
- OR
- NOT
- XOR
- Left Shift
- Right Shift

## 📂 File Structure
- `src/alu.v` – ALU module
- `testbench/alu_tb.v` – Verilog testbench
- `docs/` – Block diagram and notes
- `simulation/` – Output VCD file

## ▶️ Run Simulation
Use `Icarus Verilog`:
```bash
iverilog -o alu_test src/alu.v testbench/alu_tb.v
vvp alu_test
gtkwave simulation/waveform.vcd
```