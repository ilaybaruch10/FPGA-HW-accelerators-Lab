onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /top_tb/X_i
add wave -noupdate /top_tb/Y_i
add wave -noupdate /top_tb/ALUout_o
add wave -noupdate /top_tb/ALUFN_i
add wave -noupdate /top_tb/Nflag_o
add wave -noupdate /top_tb/Cflag_o
add wave -noupdate /top_tb/Zflag_o
add wave -noupdate /top_tb/Vflag_o
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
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
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {500 ns}
