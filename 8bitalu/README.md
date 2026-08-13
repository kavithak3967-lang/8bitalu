# 8-Bit ALU Design Using Verilog

## 📌 Project Overview

This project implements an **8-bit Arithmetic Logic Unit (ALU)** using Verilog HDL.

An ALU is a digital circuit used in processors and computers to perform arithmetic and logical operations. The designed ALU accepts two 8-bit inputs and performs different operations based on a 3-bit operation selector.

The project includes:

* 8-bit ALU design
* Verilog HDL source code
* Verilog testbench
* Simulation and verification
* Carry and zero status outputs

---

## 🎯 Objectives

The main objectives of this project are:

1. To design an 8-bit ALU using Verilog HDL.
2. To implement arithmetic operations such as addition and subtraction.
3. To implement logical operations such as AND, OR, and XOR.
4. To verify the ALU using a testbench.
5. To simulate the design and observe the output waveforms.
6. To understand the basic operation of an ALU used in digital systems.

---

## ⚙️ ALU Operations

The ALU supports the following operations:

| Opcode | Operation | Description |
| ------ | --------- | ----------- |
| `000`  | ADD       | A + B       |
| `001`  | SUB       | A - B       |
| `010`  | AND       | A AND B     |
| `011`  | OR        | A OR B      |
| `100`  | XOR       | A XOR B     |
| `101`  | NOT       | NOT A       |
| `110`  | INC       | A + 1       |
| `111`  | DEC       | A - 1       |

---

## 🔌 Inputs and Outputs

### Inputs

| Signal   | Size  | Description               |
| -------- | ----- | ------------------------- |
| `A`      | 8-bit | First input               |
| `B`      | 8-bit | Second input              |
| `opcode` | 3-bit | Selects the ALU operation |

### Outputs

| Signal   | Size  | Description                      |
| -------- | ----- | -------------------------------- |
| `result` | 8-bit | Result of the selected operation |
| `carry`  | 1-bit | Carry/borrow indication          |
| `zero`   | 1-bit | HIGH when the result is zero     |

---

## 🧮 Example

For:

```text
A = 10
B = 5
```

The ALU produces:

```text
ADD = 15
SUB = 5
AND = 0
OR  = 15
XOR = 15
INC = 11
DEC = 9
```

---

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

The design can also be simulated using tools such as ModelSim, QuestaSim, Vivado, or other Verilog-compatible simulators.

---

## 📁 Project Structure

```text
8-bit-ALU/
│
├── README.md
│
├── src/
│   └── alu_8bit.v
│
├── testbench/
│   └── alu_8bit_tb.v
│
└── simulation/
    └── simulation_results.txt
```

---

## ▶️ How to Run the Simulation

### Step 1: Install Icarus Verilog

Install Icarus Verilog on your computer.

### Step 2: Compile the Design

Open a terminal inside the project directory and run:

```bash
iverilog -o alu_sim src/alu_8bit.v testbench/alu_8bit_tb.v
```

### Step 3: Run the Simulation

```bash
vvp alu_sim
```

The testbench will display the results in the terminal.

### Step 4: Generate a Waveform

If the testbench generates a VCD file, run:

```bash
gtkwave alu_8bit.vcd
```

The waveform can then be used to verify the ALU operations.

---

## 🧪 Verification

The testbench checks all eight supported operations:

* Addition
* Subtraction
* AND
* OR
* XOR
* NOT
* Increment
* Decrement

Different input combinations are applied to the ALU and the resulting outputs are observed.

---

## 📊 Expected Result

For the test case:

```text
A = 10
B = 5
```

Expected outputs include:

```text
ADD : 15
SUB : 5
AND : 0
OR  : 15
XOR : 15
NOT : 245
INC : 11
DEC : 9
```

---

## 🚀 Applications

An ALU is an important component of:

* Microprocessors
* Microcontrollers
* CPUs
* Digital computers
* Embedded systems
* FPGA-based systems

---

## 📚 Learning Outcomes

After completing this project, the following concepts are understood:

* Verilog HDL
* Combinational logic
* Arithmetic operations
* Logic operations
* Testbench development
* Digital circuit simulation
* Waveform analysis
* Basic CPU datapath concepts

---

## 👨‍💻 Author

**8-Bit ALU Project**

Developed as a digital electronics / Verilog HDL project.

---

## 📜 License

This project is intended for educational purposes.
