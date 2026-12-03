===============================================================================
 LAB 5 - Scalar Pipelined RISC-V CPU microArchitecture (RV32IM)
 Advanced CPU Architecture and Hardware Accelerators Lab, BGU
-------------------------------------------------------------------------------
 Students :
 Omer Arnon  - 208838417
 Ilay Baruch - 209128677
 Supervisor: Mr. Ribo Hanan
===============================================================================

This archive contains two designs: a single-cycle RV32IM core (RV32IM_sc) and a
five-stage pipelined RV32IM core (RV32IM_pipeline). Both are structural, target
the Intel Cyclone IV E EP4CE115F29C7 (DE2-115), and support the RV32I base ISA
plus the M-extension "mul" instruction.

-------------------------------------------------------------------------------
 DIRECTORY STRUCTURE
-------------------------------------------------------------------------------

DUT/                         Design VHDL source files only (no testbench).
  RV32IM_sc/                 Single-cycle core:
                               cond_compilation_package.vhd - global config switches
                               const_package.vhd            - ALU opcodes / constants
                               aux_package.vhd              - component declarations
                               PLL.vhd                      - ALTPLL clock (bypassed in sim)
                               IFETCH.VHD                   - PC + ITCM (instruction ROM)
                               CONTROL.VHD                  - instruction decoder
                               IDECODE.VHD                  - register file + immediates
                               EXECUTE.VHD                  - ALU, branch, + full mul
                               DMEMORY.VHD                  - DTCM (data memory)
                               RV32I_CORE.vhd               - structural top level

  RV32IM_pipeline/           Pipelined core (same modules as above) plus:
                               MULT.vhd      - 2-stage 16-bit multiplier (EX + MEM)
                               HAZARD.vhd    - forwarding unit + stall (interlock) unit
                               PIPE_REGS.vhd - ID/EX, EX/MEM, MEM/WB pipeline registers
                             (IFETCH.VHD and RV32I_CORE.vhd are the pipelined versions;
                              the ITCM output register also serves as the IF/ID boundary.)

TB/                          Testbench for each design (full-core).
  RV32IM_sc/tb_RV32IM_sc.vhd            - single-cycle testbench
  RV32IM_pipeline/tb_RV32IM_pipeline.vhd- pipeline testbench
                             NOTE: the VHDL entity inside both files is named
                             "tb_RV32I" (kept unchanged so the .do scripts below
                             run as-is); only the file name is per the spec.

SIM/                         ModelSim .do scripts.
  RV32IM_sc/ , RV32IM_pipeline/
                               run_test1.do .. run_test4.do - compile the design and
                                   run benchmark testN to completion; each dumps the
                                   ModelSim DTCM and compares it to the RARS golden.
                               RV32I.do / RV32I_pipe.do     - grouped wave layout.
                               dump_vcd.do                  - writes the power VCD.

DOC/                         Project documentation.
                               Readme.txt      - this file.
                               lab5.pdf - full report (clause 9).

Quartus/                     Signal-Tap (.stp), SDC (.sdc) and SOF (.sof) per design.
  RV32IM_sc/                   SDC1.sdc      (SC .stp and .sof: see ACTION ITEMS below)
  RV32IM_pipeline/             SDC1.sdc, pipe_stp1.stp, pipe_stp4.stp
                               (pipeline .sof: see ACTION ITEMS below)

-------------------------------------------------------------------------------
 HOW TO SIMULATE (ModelSim, VHDL-2008)
-------------------------------------------------------------------------------
1. In DUT/<design>/cond_compilation_package.vhd set  G_MODELSIM = 1  (bypass PLL).
   Set it back to 0 for Quartus / FPGA compilation.

2. In IFETCH.VHD (ITCM) and DMEMORY.VHD (DTCM), re-point the two hard-coded
   'init_file' paths to this machine's testN ITCM.hex / DTCM.hex.
   (The benchmark hex files are not part of this archive.)

3. From the design root run:  do SIM/<design>/run_testN.do
   Each script compiles with 'vcom -2008', runs the benchmark, and reports
   MATCH / mismatch against the RARS golden DTCM.

Result: all four benchmarks match the golden model (1024/1024 words) on both
designs. Measured pipeline IPC: test1 0.796, test2 0.790, test3 0.820, test4 0.818.

-------------------------------------------------------------------------------
 HOW TO COMPILE FOR FPGA (Quartus Prime 21.1)
-------------------------------------------------------------------------------
Set G_MODELSIM = 0, add the DUT/<design> VHDL files and the matching SDC to a
Quartus project (top-level entity RV32I_CORE), then compile. Both designs
compile with 0 errors. Reset is KEY0 (active-low on the board).

-------------------------------------------------------------------------------
 ACTION ITEMS BEFORE ZIPPING  (files not present in the source repository)
-------------------------------------------------------------------------------
  * Quartus/RV32IM_sc/        - add the single-cycle Signal-Tap file (.stp)
  * Quartus/RV32IM_sc/        - add the single-cycle programming file LAB5_SC.sof
  * Quartus/RV32IM_pipeline/  - add the pipeline programming file  LAB5_PIPE.sof
  (.sof files are produced by a full Quartus compilation and are git-ignored,
   so they must be copied in manually.)


