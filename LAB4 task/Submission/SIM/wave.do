onerror {resume}
quietly WaveActivateNextPane {} 0

# ============================================================
#  1. CLOCK / CONTROL
# ============================================================
add wave -noupdate -divider {1. Clock / Control}
add wave -noupdate -radix binary -color White  /tb/clk
add wave -noupdate -radix binary -color Orange /tb/rst
add wave -noupdate -radix binary -color Orange /tb/ena

# ============================================================
#  2. INSTRUCTION / OPERANDS (testbench stimulus)
# ============================================================
add wave -noupdate -divider {2. Opcode / Operands}
add wave -noupdate -radix binary      -color Yellow  /tb/ALUFN
add wave -noupdate -radix hexadecimal -color Cyan    /tb/Y
add wave -noupdate -radix hexadecimal -color Magenta /tb/X

# ============================================================
#  3. ALU - input gating (per ALUFN[4:3])   (alu.vhd)
# ============================================================
add wave -noupdate -divider {3. ALU input gating}
add wave -noupdate -group {Adder in}   -radix hexadecimal -color Cyan    /tb/dut/u_alu/Y_adder
add wave -noupdate -group {Adder in}   -radix hexadecimal -color Magenta /tb/dut/u_alu/X_adder
add wave -noupdate -group {Logic in}   -radix hexadecimal -color Cyan    /tb/dut/u_alu/Y_logic
add wave -noupdate -group {Logic in}   -radix hexadecimal -color Magenta /tb/dut/u_alu/X_logic
add wave -noupdate -group {Shifter in} -radix hexadecimal -color Cyan    /tb/dut/u_alu/Y_shifter
add wave -noupdate -group {Shifter in} -radix hexadecimal -color Magenta /tb/dut/u_alu/X_shifter

# ============================================================
#  4. ALU - sub-unit results               (alu.vhd)
# ============================================================
add wave -noupdate -divider {4. ALU sub-unit results}
add wave -noupdate -radix hexadecimal -color Green  /tb/dut/u_alu/Adder_res
add wave -noupdate -radix binary      -color White  /tb/dut/u_alu/carry_out_int
add wave -noupdate -radix hexadecimal -color Green  /tb/dut/u_alu/Shifter_res
add wave -noupdate -radix binary      -color White  /tb/dut/u_alu/shifter_cout
add wave -noupdate -radix hexadecimal -color Green  /tb/dut/u_alu/logic_res

# ============================================================
#  5. ALU - final result & flags
# ============================================================
add wave -noupdate -divider {5. ALU result & flags}
add wave -noupdate -radix hexadecimal -color Green  /tb/dut/u_alu/final_result
add wave -noupdate -radix hexadecimal -color Green  /tb/ALUout
add wave -noupdate -group {Flags}     -radix binary -color Orange /tb/Nflag
add wave -noupdate -group {Flags}     -radix binary -color Orange /tb/Cflag
add wave -noupdate -group {Flags}     -radix binary -color Orange /tb/Zflag
add wave -noupdate -group {Flags}     -radix binary -color Orange /tb/Vflag
add wave -noupdate -group {V calc}    -radix binary -color Gray70 /tb/dut/u_alu/v_sub
add wave -noupdate -group {V calc}    -radix binary -color Gray70 /tb/dut/u_alu/v_a_msb
add wave -noupdate -group {V calc}    -radix binary -color Gray70 /tb/dut/u_alu/v_b_msb

# ============================================================
#  6. PWM gating  (digital_system, Figure 4)
# ============================================================
add wave -noupdate -divider {6. PWM gating}
add wave -noupdate -radix binary   -color White   /tb/dut/pwm_active
add wave -noupdate -radix binary   -color White   /tb/dut/ena_pwm
add wave -noupdate -radix unsigned -color Cyan    /tb/dut/Y_pwm
add wave -noupdate -radix unsigned -color Magenta /tb/dut/X_pwm

# ============================================================
#  7. PWM timer core  (pwm_unit)
# ============================================================
add wave -noupdate -divider {7. PWM timer core}
add wave -noupdate -radix unsigned -color Cyan   /tb/dut/u_pwm/timer_q
add wave -noupdate -radix binary   -color White  /tb/dut/u_pwm/equX
add wave -noupdate -radix binary   -color White  /tb/dut/u_pwm/equY
add wave -noupdate -radix binary   -color Yellow /tb/dut/u_pwm/mode_i

# ============================================================
#  8. PWM output  (combinational next + registered)
# ============================================================
add wave -noupdate -divider {8. PWM output}
add wave -noupdate -radix binary -color Gray70 /tb/dut/u_pwm/pwm_next
add wave -noupdate -radix binary -color Green  /tb/dut/u_pwm/pwm_q
add wave -noupdate -radix binary -color Green  /tb/PWMout

TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 250
configure wave -valuecolwidth 90
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits us
update
WaveRestoreZoom {0 ps} {8 us}
