onerror {resume}
add list /logic_tb/Y
add list /logic_tb/X
add list /logic_tb/ALUFN
add list /logic_tb/res_o
configure list -usestrobe 0
configure list -strobestart {0 ps} -strobeperiod {0 ps}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
