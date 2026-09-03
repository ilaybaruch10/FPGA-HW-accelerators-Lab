# system_top.sdc
# Timing constraints for the full LAB4 board design (top entity = system_top).
#
# The 50 MHz board oscillator (CLOCK_50) drives the PLL; the PLL output
# (c0 = 2 MHz MCLK) clocks the synchronous subpart and the I/O registers.
# derive_pll_clocks automatically creates the generated PLL output clock,
# so we only declare the 50 MHz base clock here.

# --- Base clock: 50 MHz on-board oscillator (period 20 ns) ---
create_clock -name CLK_50 -period 20.000 [get_ports {CLOCK_50}]

# --- PLL-generated clocks (the 2 MHz MCLK on c0) ---
derive_pll_clocks
derive_clock_uncertainty

# --- Asynchronous board I/O: debounced push-buttons and switches ---
# These are human-driven, asynchronous to MCLK; exclude from timing so they
# do not create meaningless (unconstrained) setup/hold paths.
set_false_path -from [get_ports {SW[*]}]  -to [all_registers]
set_false_path -from [get_ports {KEY[*]}] -to [all_registers]

# --- Asynchronous outputs: LEDs, 7-seg displays, PWM to GPIO ---
set_false_path -from [all_registers] -to [get_ports {LEDR[*]}]
set_false_path -from [all_registers] -to [get_ports {HEX0[*] HEX1[*] HEX2[*] HEX3[*] HEX4[*] HEX5[*]}]
set_false_path -from [all_registers] -to [get_ports {GPIO_9}]
