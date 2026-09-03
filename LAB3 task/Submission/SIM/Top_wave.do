onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {TB drive / Top boundary}
add wave -noupdate /top_tb/clk
add wave -noupdate /top_tb/rst
add wave -noupdate /top_tb/ena
add wave -noupdate /top_tb/TBactive
add wave -noupdate /top_tb/done
add wave -noupdate -divider {Control FSM}
add wave -noupdate /top_tb/U_DUT/U_CTRL/current_state
add wave -noupdate /top_tb/U_DUT/U_CTRL/Cin
add wave -noupdate /top_tb/U_DUT/U_CTRL/FlagEn
add wave -noupdate /top_tb/U_DUT/U_CTRL/Cout
add wave -noupdate /top_tb/U_DUT/U_CTRL/PCin
add wave -noupdate /top_tb/U_DUT/U_CTRL/PCsel
add wave -noupdate /top_tb/U_DUT/U_CTRL/IRin
add wave -noupdate /top_tb/U_DUT/U_CTRL/Ain
add wave -noupdate /top_tb/U_DUT/U_CTRL/RFin
add wave -noupdate /top_tb/U_DUT/U_CTRL/RFout
add wave -noupdate /top_tb/U_DUT/U_CTRL/DTCM_addr_in
add wave -noupdate /top_tb/U_DUT/U_CTRL/DTCM_out
add wave -noupdate /top_tb/U_DUT/U_CTRL/DTCM_wr
add wave -noupdate /top_tb/U_DUT/U_CTRL/Imm1_in
add wave -noupdate /top_tb/U_DUT/U_CTRL/Imm2_in
add wave -noupdate -radix binary /top_tb/U_DUT/U_CTRL/RFaddr_rd
add wave -noupdate -radix binary /top_tb/U_DUT/U_CTRL/RFaddr_wr
add wave -noupdate -radix binary /top_tb/U_DUT/U_CTRL/ALUFN
add wave -noupdate -divider {Datapath: BUS / IR / PC}
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/BUS_w
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/IR_q
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/PC_q
add wave -noupdate -divider {Datapath: REG-A / ALU / REG-C / flags}
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/A_q
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/ALU_y_w
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/C_q
add wave -noupdate /top_tb/U_DUT/U_DP/Cflag_q
add wave -noupdate /top_tb/U_DUT/U_DP/Zflag_q
add wave -noupdate /top_tb/U_DUT/U_DP/Nflag_q
add wave -noupdate -divider {RF (R0..R5)}
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_RF/sysRF(0)
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_RF/sysRF(1)
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_RF/sysRF(2)
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_RF/sysRF(3)
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_RF/sysRF(4)
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_RF/sysRF(5)
add wave -noupdate -divider DTCM
add wave -noupdate -radix hexadecimal /top_tb/U_DUT/U_DP/U_DTCM/sysRAM(0)
add wave -noupdate -radix hexadecimal /top_tb/DTCM_tb_out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 96
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {1386 ns}
