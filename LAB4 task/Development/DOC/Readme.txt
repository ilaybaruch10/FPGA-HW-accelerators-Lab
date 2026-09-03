LAB4 - Advanced CPU Architecture & Hardware Accelerators
DUT Files - Functional Description
=========================================================

The digital system is built bottom-up from the LAB1 ALU and wrapped, for the
DE2-115 board, by a PLL, an I/O interface, and a structural top. The top-level
entity (system_top) is purely structural; all other modules are structural,
behavioral, or mixed as noted.

-----------------------------------------------------------------------------
LAB1 combinational building blocks (reused unchanged)
-----------------------------------------------------------------------------

FA.vhd
------
1-bit Full Adder.
Inputs : xi, yi (data bits), cin (carry-in).
Outputs: s (sum), cout (carry-out).
s = xi XOR yi XOR cin ; cout via majority logic.
Building block of the AdderSub ripple-carry chain. (dataflow)

AdderSub.vhd
------------
Generic n-bit Adder / Subtractor (n = 8).
Inputs : Y_i, X_i (n-bit), ALUFN_i[2:0] (operation select).
Outputs: res_o (n-bit), cout_o (carry-out).
  000 -> Y+X   001 -> Y-X   010 -> neg(X)   011 -> Y+2   100 -> Y-2   else 0
Structural: n FA instances in a ripple-carry chain; subtraction by
XOR-inverting X and forcing carry-in = 1.

Shifter.vhd
-----------
Generic n-bit Barrel Shifter (k = log2(n) = 3 stages).
Inputs : Y_i (data), X_i (shift amount), ALUFN_i[2:0] (direction).
Outputs: res_o (shifted result), Cout_o (last bit shifted out).
  000 -> SHL by X[k-1:0]   001 -> SHR by X[k-1:0]   else 0
Structural: k stages of n 2:1 muxes.

Logic.vhd
---------
Generic n-bit bitwise Boolean unit.
Inputs : Y_i, X_i (n-bit), ALUFN_i[2:0] (operation select).
Output : res_o (n-bit).
  000 NOT Y  001 Y OR X  010 Y AND X  011 Y XOR X
  100 Y NOR X  101 Y NAND X  110 Y XNOR X  else 0
Dataflow: single concurrent assignment.

alu.vhd  (LAB1 top, renamed for LAB4)
-------------------------------------
Combinational subpart of the digital system (Figure 3/4).
Inputs : Y_i, X_i (n-bit), ALUFN_i[4:0].
Outputs: ALUout_o (n-bit), Nflag_o, Cflag_o, Zflag_o, Vflag_o.
ALUFN_i[4:3] selects the active unit: 01->AdderSub, 10->Shifter, 11->Logic.
ALUFN_i[2:0] is the unit operation code.
Flags: N (result MSB), C (carry-out of add/shift), Z (result = 0),
V (signed overflow of add/sub).
Structural: input gating, unit instantiation, 4-to-1 output mux, flag logic.

-----------------------------------------------------------------------------
LAB4 additions
-----------------------------------------------------------------------------

pwm_unit.vhd
------------
Synchronous subpart: 16-bit timer + PWM output (Figure 5).
Inputs : clk_i, rst_i, ena_i (active-high, synchronous), mode_i[1:0],
         Y_i, X_i (16-bit).
Output : pwm_o.
A 16-bit timer ramps 0..Y then wraps on EQUY (period = Y+1). The output is
event-driven (set/reset on the EQUX/EQUY pulses) so the X-edge and Y-edge
share one identical clock of latency, and is taken through a single output
register (glitch-free; forced low when disabled). Modes:
  00 Set/Reset (high in [X,Y])   01 Reset/Set (complement)   10 Toggle at X.
(behavioral)

seg7.vhd
--------
4-bit hexadecimal to 7-segment decoder, active-low (DE2-115).
Input : nibble_i[3:0]. Output: seg_o[6:0] (g f e d c b a). (dataflow)

pll.vhd
-------
Altera ALTPLL megafunction wrapper. 50 MHz CLOCK_50 -> 2 MHz c0 (MCLK),
divide_by = 25, Cyclone IV E. Provides the system clock for the
synchronous subpart and the I/O registers. (megafunction)

io_wrapper.vhd
--------------
DE2-115 input/output interface (Figure 7).
Inputs : clk_i, SW[9:0], KEY[3:0], ALUout_i[7:0], N_i/C_i/Z_i/V_i.
Outputs: Ywide_o/Xwide_o (16-bit), ALUFN_o[4:0], pwm_ena_o, pwm_rst_o,
         LEDR[9:0], HEX0..HEX5[6:0].
  - SW7-0 = shared data bus; SW9 selects Low/High byte.
  - KEY0/KEY1 latch the Y/X byte; KEY2 latches the 5-bit ALUFN.
  - SW8 = PWM enable; KEY3 = PWM reset (active-low button).
  - HEX5-4 show ALUout, HEX3-2 show Y, HEX1-0 show X (byte per SW9).
  - LEDR9-5 echo ALUFN; LEDR3-0 show flags {N,C,Z,V}.
Instantiates six seg7 decoders. (RTL / mixed)

digital_system.vhd
------------------
The DUT core (Figure 3): the two concurrent subparts.
Inputs : clk_i, rst_i, ena_i, Y_i/X_i (16-bit), ALUFN_i[4:0].
Outputs: ALUout_o[7:0], N/C/Z/V flags, PWMout_o.
Instantiates the combinational alu (low byte) and the synchronous pwm_unit.
Per Figure 4, the PWM Y/X data and enable are gated by ALUFN[4:3]="00", so the
PWM runs only for PWM opcodes. (structural)

system_top.vhd
--------------
Board top-level (Figure 7). Purely STRUCTURAL.
Ports map directly to board pins: CLOCK_50, SW[9:0], KEY[3:0], LEDR[9:0],
HEX0..HEX5[6:0], GPIO_9.
Instantiates: pll (50->2 MHz), io_wrapper, digital_system. PWMout -> GPIO[9].

alu_timing.vhd
--------------
Timing-analysis fixture for the COMBINATIONAL subpart (Figure 1).
Confines the pure-combinational alu between an input register (Y/X/ALUFN) and
an output register (ALUout/flags) on a single clock (clk_i), so Quartus
TimeQuest can report the ALU's fmax and critical path. Used ONLY for the
performance analysis; it is NOT part of system_top. (RTL)

-----------------------------------------------------------------------------
aux_package.vhd
---------------
Shared component package. Declares every component above (FA, AdderSub,
Shifter, Logic, alu, alu_timing, pwm_unit, seg7, pll, io_wrapper,
digital_system, system_top) so they can be referenced via
"USE work.aux_package.all". Keeps system_top a pure structural composition.
