#  IEEE 754 Half-Precision Floating Point Adder – FPGA Implementation

##  Overview

This project presents the design and implementation of an IEEE 754 compliant half-precision (16-bit) floating-point adder using Verilog HDL. The design is verified through simulation and implemented on FPGA hardware to demonstrate correct functionality and real-time performance.

---

##  IEEE 754 Standard

The design follows the IEEE 754 format for floating-point representation.

### Half-Precision (16-bit) Format:

* **1 bit** → Sign (S)
* **5 bits** → Exponent (E)
* **10 bits** → Mantissa (M)

### Value Representation:

$$
(-1)^S \times 1.M \times 2^{(E - Bias)}
$$

* Bias = 15

---

##  Features

* IEEE 754 compliant floating-point addition
* Handles normalized numbers
* Supports exponent alignment and mantissa addition
* Includes normalization and rounding logic
* Simulation verified and FPGA implemented

---

##  Design Architecture

The floating-point adder consists of the following stages:

1. **Exponent Comparison & Alignment**
2. **Mantissa Addition/Subtraction**
3. **Normalization**
4. **Rounding**
5. **Result Packing (Sign, Exponent, Mantissa)**

---

##  Inputs & Outputs

### Inputs:

* A [15:0] → Floating-point input
* B [15:0] → Floating-point input

### Output:

* Result [15:0] → Floating-point sum

---

##  Tools Used

* Verilog HDL
* Xilinx Vivado
* FPGA Board (Artix-7 / XC7A35T)

---

##  Simulation

The design is verified using testbench simulations to ensure correctness of floating-point addition.
A: hex representation =|decimal represenation|
A : 3c66 h =|1.1|      B: 3c66 h =|1.1|   expected : 4066h = |2.2|  result :  4066
A : 4433 h =|4.2|      B: 4233 h =|3.1|   expected : 474ch = |2.2|  result :  474c
A : 480c h =|8.1|      B: 3f99 h =|1.9|   expected : 48ffh = |2.2|  result :  48ff
and Waveforms are given below
<img width="1434" height="175" alt="image" src="https://github.com/user-attachments/assets/13dfdbe2-0152-4b7e-9038-cf679a59547e" />

---

##  FPGA Implementation

The design is synthesized and implemented on FPGA hardware to validate real-time operation and performance.



---

##  Applications

* Digital Signal Processing (DSP)
* Scientific Computing
* Machine Learning Hardware
* Graphics Processing Units (GPU)

---

##  Future Improvements

* Support for denormalized numbers
* Exception handling (NaN, Infinity)
* Pipelined architecture for high-speed operation

---

##  Author

**Milan Singh Rathore**
