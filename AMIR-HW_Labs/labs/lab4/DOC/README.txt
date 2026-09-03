
# FPGA Digital System – Extended ALU with PWM Output

## Project Description
This lab focuses on creating a fully synchronous digital system implemented on a Cyclone V FPGA board. It expands on a basic ALU developed in Lab 1 by introducing modular logic, arithmetic, shifting, and a newly integrated PWM output unit. The aim is to synthesize a clean, high-performance, and hardware-compatible digital architecture.

---

## System Inputs and Outputs

### Inputs:
- `X`, `Y`: Operands (8-bit or 16-bit depending on mode)
- `ALUFN[4:0]`: Function selector:
  - `ALUFN[4:3]` selects a functional unit:
    - `00`: PWM Output Module
    - `01`: Arithmetic Module
    - `10`: Shifter Module
    - `11`: Logic Module
  - `ALUFN[2:0]` selects the specific operation within the module
- `ENA`, `RST`, `CLK`: Control and timing signals (mainly for PWM)

### Outputs:
- `ALUout`: Output from Arithmetic, Logic, and Shift units
- `PWMout`: Signal from the PWM Output Unit
- Status Flags: `Z` (Zero), `C` (Carry), `N` (Negative), `V` (Overflow)

---

## Module Overviews

### PWM Output Unit (PWM.vhd)
This new block generates pulse-width modulated signals when `ALUFN[4:3] = "00"`:
- Operation modes selected by `ALUFN[2:0]`:
  - `000`: Set/Reset PWM mode
  - `001`: Reset/Set PWM mode
  - `010`: Toggle mode
- Inputs: 16-bit signals `X` and `Y`
- Output: `PWMout` signal
- Driven by `CLK`, `ENA`, and `RST`

### Arithmetic Unit (AdderSub.vhd)
Activated when `ALUFN[4:3] = "01"`:
- Supports standard arithmetic and special operations:
  - Add, Subtract, Negate X, Increment/Decrement Y, Swap nibbles of Y

### Shifter Unit (Shifter.vhd)
Selected by `ALUFN[4:3] = "10"`:
- Uses barrel-shifting logic based on `log2(n)` layers
- Supports:
  - Logical left shift of Y by X
  - Logical right shift of Y by X

### Logic Unit (Logic.vhd)
Activated with `ALUFN[4:3] = "11"`:
- Performs bitwise operations such as:
  - NOT, AND, OR, XOR, NAND, NOR, XNOR

---

## System Integration – Top Module (top.vhd)
The `top` module routes all input signals to the correct processing block based on `ALUFN`, collects outputs, and assigns them to either `ALUout` or `PWMout`. It manages interaction among all submodules and external interfaces.

---

## Testing and Evaluation

### Simulation Testing:
- Validated with waveform tools (ModelSim)
- PWM signal checked for proper timing and toggling

### Hardware Verification:
- Target board: Terasic DE10-Standard
- Inputs: Switches and keys
- Outputs: LEDs, 7-seg displays, GPIO (PWM)
- Use `TopIO_Interface.vhd` and `TopIO_PureLogicWithoutPLL.vhd` for board-level mapping and testing

---

## file Summary

| File Name                    | Purpose                                 |
|-----------------------------|-----------------------------------------|
| PWM.vhd                     | Implements three PWM modes              |
| AdderSub.vhd                | Arithmetic operations unit              |
| Logic.vhd                   | Bitwise logic computation               |
| Shifter.vhd                 | Barrel shifter logic                    |
| top.vhd                     | Main integration module                 |
| FA.vhd                      | Full adder component                    |
| TopIO_Interface.vhd         | Hardware I/O integration                |
| TopIO_PureLogicWithoutPLL.vhd | Basic logic mode testing (no clocking) |

---
