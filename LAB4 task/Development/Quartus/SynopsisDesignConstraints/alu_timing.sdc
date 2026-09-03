# alu_timing.sdc
# Timing constraints for the COMBINATIONAL-subpart timing fixture
# (top entity = alu_timing, Figure 1 of the task).
#
# The ALU is pure combinational, so it is confined between an input register
# and an output register clocked by clk_i. We declare that single clock; the
# combinational ALU path then sits register-to-register and TimeQuest can
# report its fmax (Reports -> Fmax Summary) and critical path.
#
# The period below is only a starting constraint. The achievable fmax is read
# from the Fmax Summary regardless; after the first run, tighten this period
# toward 1/fmax and recompile to confirm the path closes.

create_clock -name clk -period 8.403 [get_ports {clk_i}]
derive_clock_uncertainty

# Inputs/outputs of the fixture are not board pins (test harness), so cut them.
set_false_path -from [all_inputs]  -to [all_registers]
set_false_path -from [all_registers] -to [all_outputs]
