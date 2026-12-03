# run_execute.do  -- compile + run the EXECUTE unit testbench (Lab5 Part 1, mul)
# Usage in ModelSim:
#     cd C:/Users/omer2/VHDL/Lab5-VHDL
#     do SIM/run_execute.do

# 1. fresh work library
if {[file exists work]} { vdel -all }
vlib work
vmap work work

# 2. compile in dependency order (VHDL-2008 required)
vcom -2008 DUT/cond_compilation_package.vhd
vcom -2008 DUT/const_package.vhd
vcom -2008 DUT/aux_package.vhd
vcom -2008 DUT/EXECUTE.VHD
vcom -2008 TB/tb_execute.vhd

# 3. load the testbench
vsim work.tb_execute

# 4. waves
add wave -radix hexadecimal /tb_execute/ALUOp_ctrl_i
add wave -radix hexadecimal /tb_execute/read_data1_i
add wave -radix hexadecimal /tb_execute/read_data2_i
add wave -radix hexadecimal /tb_execute/alu_res_o
add wave -radix hexadecimal /tb_execute/dut/P0
add wave -radix hexadecimal /tb_execute/dut/P1
add wave -radix hexadecimal /tb_execute/dut/P2
add wave -radix hexadecimal /tb_execute/dut/P3
add wave -radix hexadecimal /tb_execute/dut/M
add wave -radix hexadecimal /tb_execute/dut/RESULT_M

# 5. run
run 1 us
wave zoom full
