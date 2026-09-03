onerror {resume}
add list -width 33 /control_tb/U_DUT/current_state
add list /control_tb/IRin
add list /control_tb/PCin
add list /control_tb/PCsel
add list /control_tb/Ain
add list /control_tb/Cin
add list /control_tb/FlagEn
add list /control_tb/Cout
add list /control_tb/RFin
add list /control_tb/RFout
add list -bin /control_tb/RFaddr_rd
add list -bin /control_tb/RFaddr_wr
add list /control_tb/DTCM_addr_in
add list /control_tb/DTCM_out
add list /control_tb/DTCM_wr
add list /control_tb/Imm1_in
add list /control_tb/Imm2_in
add list -bin /control_tb/ALUFN
add list /control_tb/done
configure list -usestrobe 1
configure list -strobestart {10 ns} -strobeperiod {20 ns}
configure list -usesignaltrigger 1
configure list -delta none
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
