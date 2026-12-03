create_clock -name CLOCK_50 -period 20.0 [get_ports clk_i]

derive_pll_clocks
