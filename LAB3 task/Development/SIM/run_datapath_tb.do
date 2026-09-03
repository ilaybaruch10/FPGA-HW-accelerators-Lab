# ====================================================================
# run_datapath_tb.do
# Recompile, load, set up wave + list, run, and dump the list.
# Usage:  cd to this SIM folder in ModelSim, then:  do run_datapath_tb.do
# ====================================================================

# ---- 1. Clean rebuild ---------------------------------------------------
# Unload any existing simulation, then clean & recreate the work library.
catch {quit -sim}
catch {vdel -all -lib work}
vlib work
vmap work work

set DUT "../DUT"
set TB  "../TB"

vcom -2002 -explicit "$DUT/aux_package.vhd"
vcom -2002 -explicit "$DUT/RF.vhd"
vcom -2002 -explicit "$DUT/dataMem.vhd"
vcom -2002 -explicit "$DUT/progMem.vhd"
vcom -2002 -explicit "$DUT/BidirPin.vhd"
vcom -2002 -explicit "$DUT/Datapath.vhd"
vcom -2002 -explicit "$TB/Datapath_tb.vhd"

# ---- 2. Load --------------------------------------------------------------
vsim -t ns work.datapath_tb

# ---- 3. WAVE view ---------------------------------------------------------
add wave -divider "Clock / mode"
add wave sim:/datapath_tb/clk
add wave sim:/datapath_tb/rst
add wave sim:/datapath_tb/TBactive

add wave -divider "Control strobes"
add wave sim:/datapath_tb/IRin sim:/datapath_tb/PCin sim:/datapath_tb/PCsel
add wave sim:/datapath_tb/Ain  sim:/datapath_tb/Cin  sim:/datapath_tb/FlagEn sim:/datapath_tb/Cout
add wave sim:/datapath_tb/RFin sim:/datapath_tb/RFout
add wave sim:/datapath_tb/Imm1_in sim:/datapath_tb/Imm2_in
add wave sim:/datapath_tb/DTCM_addr_in sim:/datapath_tb/DTCM_out sim:/datapath_tb/DTCM_wr
add wave -radix bin sim:/datapath_tb/RFaddr_rd
add wave -radix bin sim:/datapath_tb/RFaddr_wr
add wave -radix bin sim:/datapath_tb/ALUFN

add wave -divider "BUS / IR / PC"
add wave -radix hex sim:/datapath_tb/U_DUT/BUS_w
add wave -radix hex sim:/datapath_tb/U_DUT/IR_q
add wave -radix hex sim:/datapath_tb/U_DUT/PC_q

add wave -divider "REG-A / ALU / REG-C / flags"
add wave -radix hex sim:/datapath_tb/U_DUT/A_q
add wave -radix hex sim:/datapath_tb/U_DUT/ALU_y_w
add wave -radix hex sim:/datapath_tb/U_DUT/C_q
add wave sim:/datapath_tb/Cflag sim:/datapath_tb/Zflag sim:/datapath_tb/Nflag

add wave -divider "RF (R0..R5)"
add wave -radix hex sim:/datapath_tb/U_DUT/U_RF/sysRF(0)
add wave -radix hex sim:/datapath_tb/U_DUT/U_RF/sysRF(1)
add wave -radix hex sim:/datapath_tb/U_DUT/U_RF/sysRF(2)
add wave -radix hex sim:/datapath_tb/U_DUT/U_RF/sysRF(3)
add wave -radix hex sim:/datapath_tb/U_DUT/U_RF/sysRF(4)
add wave -radix hex sim:/datapath_tb/U_DUT/U_RF/sysRF(5)

add wave -divider "DTCM"
add wave -radix hex sim:/datapath_tb/U_DUT/DTCM_AR_q
add wave -radix hex sim:/datapath_tb/U_DUT/U_DTCM/sysRAM(0)
add wave -radix hex sim:/datapath_tb/DTCM_tb_out

# ---- 4. LIST view (minimal, for diffing against golden) ------------------
# Sample once per clock cycle (rising edge at 10ns + n*20ns) instead of
# every delta cycle -> short, deterministic dump.
configure list -delta none
configure list -strobestart {10 ns} -strobeperiod {20 ns} -usestrobe 1

add list -hex sim:/datapath_tb/U_DUT/IR_q
add list -hex sim:/datapath_tb/U_DUT/PC_q
add list -hex sim:/datapath_tb/U_DUT/U_RF/sysRF(0)
add list -hex sim:/datapath_tb/U_DUT/U_RF/sysRF(1)
add list -hex sim:/datapath_tb/U_DUT/U_RF/sysRF(2)
add list -hex sim:/datapath_tb/U_DUT/U_RF/sysRF(3)
add list -hex sim:/datapath_tb/U_DUT/U_RF/sysRF(4)
add list -hex sim:/datapath_tb/U_DUT/U_RF/sysRF(5)
add list -hex sim:/datapath_tb/U_DUT/U_DTCM/sysRAM(0)
add list      sim:/datapath_tb/Cflag
add list      sim:/datapath_tb/Zflag
add list      sim:/datapath_tb/Nflag

# ---- 5. Run ---------------------------------------------------------------
run -all

# ---- 6. Dump List to file for TextCompare --------------------------------
write list  datapath_tb_list.lst
write wave  datapath_tb_wave.wlf

wave zoom full

echo "----------------------------------------------------------"
echo " Done. List dumped to:  SIM/datapath_tb_list.lst"
echo " Compare it against:    TB/golden/list_checkpoints_expected.txt"
echo "----------------------------------------------------------"
