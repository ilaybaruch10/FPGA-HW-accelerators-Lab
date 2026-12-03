DUT Files - Functional Description
===================================

FA.vhd
------
1-bit Full Adder.
Inputs : xi, yi (data bits), cin (carry-in).
Outputs: s (sum), cout (carry-out).
Computes s = xi XOR yi XOR cin and cout via majority logic.
Used as the building block for the AdderSub ripple-carry chain.



AdderSub.vhd
------------
Generic n-bit Arithmetic Unit (Adder / Subtractor).
Inputs : Y_i, X_i (n-bit operands), ALUFN_i[2:0] (operation select).
Outputs: res_o (n-bit result), cout_o (carry-out).
Operations (selected by ALUFN_i[2:0]):
  000 -> Y + X
  001 -> Y - X   (2's complement)
  010 -> neg(X)  (0 - X)
  011 -> Y + 2
  100 -> Y - 2
  others -> 0
Structural architecture: n FA instances in a ripple-carry chain.
Subtraction is achieved by XOR-inverting X and setting carry-in = 1.



Shifter.vhd
-----------
Generic n-bit Barrel Shifter (k = log2(n) stages).
Inputs : Y_i (n-bit data), X_i (n-bit shift amount), ALUFN_i[2:0] (direction select).
Outputs: res_o (n-bit shifted result), Cout_o (last bit shifted out).
Operations (selected by ALUFN_i[2:0]):
  000 -> SHL: shift Y left  by X[k-1:0] positions
  001 -> SHR: shift Y right by X[k-1:0] positions
  others -> 0
Structural architecture: k stages of n 2:1 muxes (barrel shifter).
Direction is derived internally from ALUFN_i(0).



Logic.vhd
---------
Generic n-bit Bitwise Boolean Logic Unit.
Inputs : Y_i, X_i (n-bit operands), ALUFN_i[2:0] (operation select).
Output : res_o (n-bit result).
Operations (selected by ALUFN_i[2:0]):
  000 -> NOT Y
  001 -> Y OR  X
  010 -> Y AND X
  011 -> Y XOR X
  100 -> Y NOR X
  101 -> Y NAND X
  110 -> Y XNOR X
  others -> 0
Dataflow architecture: single concurrent signal assignment.



aux_package.vhd
---------------
Shared component package.
Declares all reusable components (FA, AdderSub, Shifter, Logic, top)
with their generics and port lists so they can be referenced across
all DUT and TB files via "USE work.aux_package.all".



top.vhd
-------
Top-level ALU integrating all functional units.
Inputs : Y_i, X_i (n-bit operands), ALUFN_i[4:0] (5-bit operation select).
Outputs: ALUout_o (n-bit result), Nflag_o, Cflag_o, Zflag_o, Vflag_o (status flags).
ALUFN_i[4:3] selects the active unit:
  01 -> AdderSub
  10 -> Shifter
  11 -> Logic
ALUFN_i[2:0] is passed to the selected unit as its operation code.
Status flags: N (negative), C (carry-out), Z (zero), V (overflow).
Structural architecture: input gating, unit instantiation, output mux,
and flag generation logic.
