onerror {resume}
add list -hex -width 25 /datapath_tb/U_DUT/IR_q
add list -hex /datapath_tb/U_DUT/PC_q
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(0)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(1)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(2)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(3)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(4)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(5)
add list -hex /datapath_tb/U_DUT/U_DTCM/sysRAM(0)
add list /datapath_tb/Cflag
add list /datapath_tb/Zflag
add list /datapath_tb/Nflag
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(6)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(7)
add list -hex /datapath_tb/U_DUT/U_RF/sysRF(8)
configure list -usestrobe 1
configure list -strobestart {0 ps} -strobeperiod {20 ns}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
