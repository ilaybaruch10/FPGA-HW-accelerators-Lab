onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_io_top/clk
add wave -noupdate /tb_io_top/KEY0
add wave -noupdate /tb_io_top/KEY1
add wave -noupdate /tb_io_top/KEY2
add wave -noupdate /tb_io_top/KEY3
add wave -noupdate /tb_io_top/SW_vec
add wave -noupdate /tb_io_top/HEX0
add wave -noupdate /tb_io_top/HEX1
add wave -noupdate /tb_io_top/HEX2
add wave -noupdate /tb_io_top/HEX3
add wave -noupdate /tb_io_top/HEX4
add wave -noupdate /tb_io_top/HEX5
add wave -noupdate /tb_io_top/LEDS_vector
add wave -noupdate /tb_io_top/PWMout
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
WaveRestoreZoom {0 ps} {512 ns}
