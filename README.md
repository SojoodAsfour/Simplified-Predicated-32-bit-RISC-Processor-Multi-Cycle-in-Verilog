# 🧠 ENCS4370 – Computer Architecture | Project #2  
## ✅ Design & Verification of a Simplified Predicated RISC Processor (Multi-Cycle) using Verilog

---

## 📌 Overview
This project implements a **simplified 32-bit predicated RISC processor** in **Verilog** and verifies it through simulation.

✨ The processor supports **predicated execution**, meaning an instruction executes only if **Reg[Rp] ≠ 0**.  
✅ To execute unconditionally, the programmer sets `Rp = R0` (since `R0 = 0` is treated as always-true predicate in our design).

The design follows a **multi-cycle architecture** with stages:
- 🟦 Fetch  
- 🟩 Decode  
- 🟨 Execute (ALU)  
- 🟥 Memory Access  
- 🟪 Write Back  

---

## ⚙️ Processor Specifications
- Instruction size: **32-bit**
- Word size: **32-bit**
- Registers: **32 registers (R0 → R31)**
  - `R0` hardwired to **0**
  - `R30` hardwired to **PC**
  - `R31` hardwired to **Return Address**
- Separate memories:
  - 📘 Instruction Memory
  - 📙 Data Memory
- Memory is **word-addressable**
- Predication:
  - If `Reg[Rp] == 0` → instruction is NOT executed
  - If `Reg[Rp] != 0` → instruction executes

---


### ✅ Implemented Instructions
- R-Type: `ADD, SUB, OR, NOR, AND, JR`
- I-Type: `ADDI, ORI, NORI, ANDI, LW, SW`
- J-Type: `J, CALL`

📌 Notes:
- Jump target = `PC + sign_extend(offset)`
- Immediate:
  - **Zero-extend** for logical: ORI, NORI, ANDI  
  - **Sign-extend** for others: ADDI, LW, SW  
- Negative numbers are in **two’s complement**.

---

## 🧠 Multi-Cycle Control (FSM)
The control unit is implemented as an FSM with states:
- `IF`  → Instruction Fetch
- `ID`  → Instruction Decode / Predicate Check
- `EX`  → ALU Execute
- `MEM` → Memory Access
- `WB`  → Register Writeback

✅ Predicate handling:
- If predicate is false, or instruction is `J/JR`, the control updates PC accordingly and skips execution.

---

## 🧩 Main Modules (Datapath)
Some key modules in the design:
- `InstructionMem` 📘
- `RegisterFile` 🗃️ (with R0 & PC constraints + predicate output `Prd`)
- `Split` ✂️ (instruction fields decoding)
- `Extender` & `signExt` ➕ (immediate/offset extension)
- `ALU` ➗ (ADD/SUB/OR/NOR/AND)
- `DataMemory` 💾 (LW/SW)
- `PCMUX`, `RegSrcMUX`, `alu_input_mux`, `CallMux`, `SWMUX` 🔀
- `ControlUnit` 🎛️ (FSM-based control)

---

## 🧪 Verification
Verification is done via simulation:
- ✅ Instruction sequences loaded into Instruction Memory
- ✅ Waveform inspection (e.g., `.asdb` / waveform tool)
- ✅ Test programs cover:
  - ALU ops
  - Immediate ops (sign/zero extension)
  - LW/SW memory behavior
  - J / CALL / JR
  - Predicated execution cases (execute vs skip)

---
