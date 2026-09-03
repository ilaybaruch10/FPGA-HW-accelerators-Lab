onerror {resume}
add list -width 14 /tb_edge/rst
add list /tb_edge/ena
add list /tb_edge/clk
add list /tb_edge/x
add list /tb_edge/DetectionCode
add list /tb_edge/detector
configure list -usestrobe 0
configure list -strobestart {0 ps} -strobeperiod {0 ps}
configure list -usesignaltrigger 1
configure list -delta collapse
configure list -signalnamewidth 0
configure list -datasetprefix 0
configure list -namelimit 5
