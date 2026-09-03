onerror {resume}
add list -width 15 /shifter_tb/x
add list /shifter_tb/y
add list /shifter_tb/res
add list /shifter_tb/dir
add list /shifter_tb/carry_out
configure list -usestrobe 0
configure list -strobestart {0 ns} -strobeperiod {0 ns}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
