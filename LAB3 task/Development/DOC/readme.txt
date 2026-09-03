SRMC Multi-Cycle CPU - DUT source files
========================================

Top.vhd
    Pure structural top-level wrapper. Instantiates one Control unit and
    one Datapath, wires the Control / Status buses between them, and
    forwards the test-bench access ports (TBactive, ITCM_tb_*, DTCM_tb_*)
    to the Datapath. Exposes clk / rst / ena (in) and done (out).

Control.vhd
    Control Unit FSM (Mealy, synchronous outputs). Eight states:
    S_FETCH, S_DEC1, S_R_DEC2_EX, S_R_WB, S_I_DEC2, S_I_AG,
    S_I_LD_WAIT, S_I_WB_MW. Produces every datapath control signal
    (IRin, PCin, PCsel, Ain, Cin, FlagEn, Cout, RFin / RFout,
    RFaddr_rd / RFaddr_wr, ALUFN, DTCM_addr_in / DTCM_out / DTCM_wr,
    Imm1_in / Imm2_in) plus the one-cycle done pulse to the TB.

Datapath.vhd
    Structural data fabric. Contains the Program Counter, Instruction
    Register, REG-A, the combinational ALU, REG-C with its independent
    Cin / FlagEn enables, the two sign-extenders (Imm1, Imm2), the DTCM
    address register, the 5-driver tri-state internal bus, and the
    one-hot OPC decoder. Instantiates RF, ProgMem (ITCM) and dataMem
    (DTCM).

RF.vhd
    Register File: 16 x 16-bit, one read port and one synchronous write
    port. Used by the Datapath for ra / rb / rc accesses through the
    RFaddr_rd / RFaddr_wr muxes.

progMem.vhd
    Program Memory (ITCM): 64 x 16-bit, separate read (CPU, address =
    PC) and write (TB only, via ITCM_tb_*) ports. Pre-loaded from
    ITCMinit.txt by the file-based TB flow.

dataMem.vhd
    Data Memory (DTCM): 64 x 16-bit, synchronous write, registered
    read output. Address / data / enable muxed by TBactive so the TB
    can pre-load and read back DTCM around CPU execution.

BidirPin.vhd
    Generic tri-state bidirectional I/O pin (width configurable).
    Drives IOpin from Dout when en = '1' and reads IOpin into Din.
    Provided as part of the lab infrastructure (not instantiated by
    Top in the current build).

aux_package.vhd
    Shared constants and component declarations: SRMC opcode encodings
    (OPC_add ... OPC_done), ALU function codes (ALU_add ... ALU_xor),
    RFaddr_rd / RFaddr_wr mux selects (SEL_RA / SEL_RB / SEL_RC),
    PC mux selects (PC_SEQ / PC_BRANCH), and component declarations
    for Top, Control, Datapath, RF, ProgMem, dataMem and BidirPin.
