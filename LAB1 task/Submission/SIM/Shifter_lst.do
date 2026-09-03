onerror {resume}
add list /shifter_tb/Y
add list /shifter_tb/X
add list /shifter_tb/ALUFN
add list /shifter_tb/res_o
add list /shifter_tb/Cout
configure list -usestrobe 0
configure list -strobestart {0 ps} -strobeperiod {0 ps}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
