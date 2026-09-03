# system_top.sdc
# Timing constraints for the full LAB4 board design (top entity = system_top).
#
# The 50 MHz board oscillator (CLOCK_50) drives the PLL; the PLL output
# (c0 = 2 MHz MCLK) clocks the synchronous subpart and the I/O registers.
# derive_pll_clocks automatically creates the generated PLL output clock,
# so we only declare the 50 MHz base clock here.

# --- Base clock: 50 MHz on-board oscillator (period 20 ns) ---
create_clock -period 20 [get_ports clk]

# --- PLL-generated clocks (the 2 MHz MCLK on c0) ---
derive_pll_clocks
