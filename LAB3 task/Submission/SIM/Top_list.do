onerror {resume}
add list -width 14 /top_tb/done
add list /top_tb/U_DUT/U_CTRL/current_state
add list -hex /top_tb/U_DUT/U_DP/IR_q
add list -hex /top_tb/U_DUT/U_DP/PC_q
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(0)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(1)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(2)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(3)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(4)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(5)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(8)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(9)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(10)
add list -hex /top_tb/U_DUT/U_DP/U_RF/sysRF(11)
add list -hex /top_tb/U_DUT/U_DP/U_DTCM/sysRAM(0)
add list /top_tb/U_DUT/U_DP/Cflag_q
add list /top_tb/U_DUT/U_DP/Zflag_q
add list /top_tb/U_DUT/U_DP/Nflag_q
configure list -usestrobe 1
configure list -strobestart {10 ns} -strobeperiod {20 ns}
configure list -usesignaltrigger 1
configure list -delta none
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
