onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Clock / mode}
add wave -noupdate /datapath_tb/clk
add wave -noupdate /datapath_tb/rst
add wave -noupdate /datapath_tb/TBactive
add wave -noupdate -divider {Control strobes}
add wave -noupdate /datapath_tb/IRin
add wave -noupdate /datapath_tb/PCin
add wave -noupdate /datapath_tb/PCsel
add wave -noupdate /datapath_tb/Ain
add wave -noupdate /datapath_tb/Cin
add wave -noupdate /datapath_tb/FlagEn
add wave -noupdate /datapath_tb/Cout
add wave -noupdate /datapath_tb/RFin
add wave -noupdate /datapath_tb/RFout
add wave -noupdate /datapath_tb/Imm1_in
add wave -noupdate /datapath_tb/Imm2_in
add wave -noupdate /datapath_tb/DTCM_addr_in
add wave -noupdate /datapath_tb/DTCM_out
add wave -noupdate /datapath_tb/DTCM_wr
add wave -noupdate -radix binary /datapath_tb/RFaddr_rd
add wave -noupdate -radix binary /datapath_tb/RFaddr_wr
add wave -noupdate -radix binary /datapath_tb/ALUFN
add wave -noupdate -divider {BUS / IR / PC}
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/BUS_w
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/IR_q
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/PC_q
add wave -noupdate -divider {REG-A / ALU / REG-C / flags}
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/A_q
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/ALU_y_w
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/C_q
add wave -noupdate /datapath_tb/Cflag
add wave -noupdate /datapath_tb/Zflag
add wave -noupdate /datapath_tb/Nflag
add wave -noupdate -divider {RF (R0..R5)}
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(0)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(1)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(2)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(3)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(4)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(5)
add wave -noupdate -divider DTCM
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/DTCM_AR_q
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_DTCM/sysRAM(0)
add wave -noupdate -radix hexadecimal /datapath_tb/DTCM_tb_out
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(6)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(7)
add wave -noupdate -radix hexadecimal /datapath_tb/U_DUT/U_RF/sysRF(8)
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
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
WaveRestoreZoom {0 ps} {1050 ns}
