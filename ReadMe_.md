# Advanced CPU Architecture & Hardware Accelerators

This repository contains the laboratory assignments and the final project for the Advanced CPU Architecture and Hardware Accelerators course at Ben-Gurion University of the Negev. 

The projects focus on digital logic design, processor microarchitecture (from custom multi-cycle CPUs to pipelined RISC-V cores), and hardware acceleration using VHDL. All hardware designs target the **Intel/Altera Cyclone IV E (DE2-115 - EP4CE115F29C7)** FPGA.

## 📁 Repository Structure

* **`LAB1 task`**: Combinational ALU Design. Implementation of a generic n-bit arithmetic and logic unit featuring a ripple-carry adder/subtractor, barrel shifter, and bitwise logic operations.
* **`LAB2 task`**: Synchronous Sequence Detection System. RTL modeling of a state machine utilizing a shift register and arithmetic comparison to detect specific data sequences.
* **`LAB3 task`**: SRMC Multi-Cycle CPU. A custom multi-cycle processor architecture featuring a Mealy FSM control unit, a structured datapath, a register file, and separate program/data memories.
* **`LAB4 task`**: Advanced Digital System with PWM. Extends the LAB1 ALU into a fully synchronous system. Introduces a 16-bit timer with a glitch-free PWM output and a dedicated DE2-115 I/O wrapper for board interaction (switches, buttons, 7-segment displays).
* **`LAB5 task`**: Scalar Pipelined RISC-V CPU (RV32IM). Implementation of the RV32I base ISA plus the M-extension. Includes two microarchitectures:
  * A Single-Cycle core.
  * A 5-stage Pipelined core with data forwarding, hazard detection (interlock), and a multi-stage multiplier.
* **`Final Project - RISCV MCU`**: A complete, fully functional RV32IM-based Microcontroller Unit (MCU). Features include:
  * Single-cycle Harvard architecture core.
  * Custom interrupt subsystem (programmable vector table, priority encoder).
  * Memory-mapped I/O (GPIO, HEX displays).
  * Advanced Basic Timer (prescaler, PWM, input capture).
  * Hardware Divider Accelerator running on an independent, higher-frequency clock domain (using CDC synchronizers).
* **`Compiler_Emulator_Simulator_v2.exe`**: A dedicated utility for compiling code, emulating execution, and generating memory initialization files for the testbenches.

## 🛠️ Tools & Technologies

* **Hardware Description Language:** VHDL (compiled with VHDL-2008 standards).
* **Synthesis & Implementation:** Intel Quartus Prime (tested on version 21.1).
* **Simulation & Verification:** ModelSim.
* **Target FPGA:** Terasic DE2-115 (Intel Cyclone IV E).

## 🚀 Simulation & Build Instructions

Most projects in this repository support conditional compilation for either simulation or synthesis. 

### Running Simulations (ModelSim)
1. Navigate to the `cond_compilation_package.vhd` file within the desired project's `DUT` folder.
2. Set `G_MODELSIM = 1` to bypass the PLL and enable simulation-friendly clock generation.
3. Open ModelSim and execute the corresponding `.do` scripts located in the `SIM` directory (e.g., `do SIM/<project>/run_test1.do`).

### Compiling for FPGA (Quartus Prime)
1. Ensure `G_MODELSIM = 0` in `cond_compilation_package.vhd` to instantiate the ALTPLL megafunction.
2. Create a Quartus project and add all files from the `DUT` directory, along with the provided `.sdc` timing constraints.
3. Set the top-level entity appropriately (e.g., `system_top` or `RV32I_CORE`).
4. Compile the design and program the DE2-115 board via JTAG using the generated `.sof` file.