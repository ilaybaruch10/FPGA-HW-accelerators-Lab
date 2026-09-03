onerror {resume}
add list -width 16 /addersub_tb/x
add list /addersub_tb/y
add list /addersub_tb/result
add list /addersub_tb/alufn
add list /addersub_tb/carry_out
configure list -usestrobe 0
configure list -strobestart {0 ns} -strobeperiod {0 ns}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
