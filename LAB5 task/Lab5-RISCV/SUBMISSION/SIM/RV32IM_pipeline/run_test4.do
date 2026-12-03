# run_test4.do -- full-core PIPELINED RV32IM sim, running benchmark test4
# Usage in ModelSim:
#     cd C:/Users/ilay2/Desktop/LAB5/Lab5-RISCV/Lab5-VHDL_PIPELINED
#     do SIM/run_test4.do
#
# Prereqs:
#   - G_MODELSIM = 1 in cond_compilation_package.vhd  (bypass PLL)
#   - IFETCH.VHD / DMEMORY.VHD init_file -> test4/RV32IM .hex (BOTH)

if {[file exists work]} { vdel -all }
vlib work
vmap work work
vmap altera_mf C:/intelFPGA/20.1/modelsim_ase/altera/vhdl/altera_mf

vcom -2008 DUT/cond_compilation_package.vhd
vcom -2008 DUT/const_package.vhd
vcom -2008 DUT/aux_package.vhd
vcom -2008 DUT/MULT.vhd
vcom -2008 DUT/HAZARD.vhd
vcom -2008 DUT/PIPE_REGS.vhd
vcom -2008 DUT/IFETCH.VHD
vcom -2008 DUT/IDECODE.VHD
vcom -2008 DUT/CONTROL.VHD
vcom -2008 DUT/EXECUTE.VHD
vcom -2008 DUT/DMEMORY.VHD
vcom -2008 DUT/RV32I_CORE.vhd
vcom -2008 TB/tb_RV32I.vhd

vsim -L altera_mf -L lpm work.tb_RV32I

add wave -radix hexadecimal /tb_rv32i/clk_i
add wave -radix hexadecimal /tb_rv32i/rst_i
add wave -radix unsigned    /tb_rv32i/pc_o
add wave -radix hexadecimal /tb_rv32i/instruction_o
add wave -radix decimal     /tb_rv32i/alu_res_o
add wave -radix hexadecimal /tb_rv32i/MemWrite_ctrl_o
add wave -radix unsigned    /tb_rv32i/dtcm_addr_o
add wave -radix decimal     /tb_rv32i/dtcm_data_wr_o
add wave -radix unsigned    /tb_rv32i/CLKCNT_o
add wave -radix unsigned    /tb_rv32i/STCNT_o
add wave -radix unsigned    /tb_rv32i/FHCNT_o
add wave -radix hexadecimal /tb_rv32i/CORE/flush_w
add wave -radix hexadecimal /tb_rv32i/CORE/stall_w

# test4 is a large program; pipeline stalls/flushes stretch it -> run long
run 700 us
wave zoom full

echo "==== memory instances (for DTCM dump) ===="
mem list
