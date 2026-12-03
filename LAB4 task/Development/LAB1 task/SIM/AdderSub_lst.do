onerror {resume}
add list -width 16 /addersub_tb/Y
add list /addersub_tb/X
add list /addersub_tb/ALUFN
add list /addersub_tb/res_o
add list /addersub_tb/cout_o
configure list -usestrobe 0
configure list -strobestart {0 ps} -strobeperiod {0 ps}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
