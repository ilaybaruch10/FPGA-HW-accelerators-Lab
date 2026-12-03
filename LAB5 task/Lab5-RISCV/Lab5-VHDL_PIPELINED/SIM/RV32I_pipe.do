# RV32I_pipe.do -- Wave layout for the 5-stage PIPELINED RV32IM core.
#   Pipeline counterpart of the single-cycle SIM/RV32I.do.
#   Usage (after a run_testN.do has loaded the design):
#       do SIM/RV32I_pipe.do
#       log -r /*
#       restart -f
#       run 700 us
#       wave zoom full
#
# Groups: TOP summary | PIPELINE FLOW (Fig.8 per-stage taps) | HAZARD+FORWARD
#         | IFETCH | IDECODE | CONTROL | ID/EX | EXECUTE | MULT | EX/MEM
#         | DMEMORY | MEM/WB + WB

onerror {resume}
quietly WaveActivateNextPane {} 0

#=====================================================================
# TOP : clock, reset and the three IPC counters
#=====================================================================
add wave -noupdate -radix hexadecimal /tb_rv32i/clk_i
add wave -noupdate -radix hexadecimal /tb_rv32i/rst_i
add wave -noupdate -color Cyan -itemcolor Cyan -radix unsigned /tb_rv32i/CLKCNT_o
add wave -noupdate -color Yellow -itemcolor Yellow -radix unsigned /tb_rv32i/STCNT_o
add wave -noupdate -color Orange -itemcolor Orange -radix unsigned /tb_rv32i/FHCNT_o

#=====================================================================
# PIPELINE FLOW : the Figure-8 per-stage PC + instruction taps.
#   Read a column top-to-bottom to see one instruction move IF->WB.
#   (IF and ID share the IF/ID boundary inside IFETCH.)
#=====================================================================
add wave -noupdate -expand -group {PIPELINE FLOW} -color Magenta -itemcolor Magenta -radix hexadecimal /tb_rv32i/CORE/pc_if
add wave -noupdate -expand -group {PIPELINE FLOW} -color Blue -itemcolor Blue -radix hexadecimal /tb_rv32i/CORE/instr_if
add wave -noupdate -expand -group {PIPELINE FLOW} -color Magenta -itemcolor Magenta -radix hexadecimal /tb_rv32i/CORE/x_pc
add wave -noupdate -expand -group {PIPELINE FLOW} -color Blue -itemcolor Blue -radix hexadecimal /tb_rv32i/CORE/x_instr
add wave -noupdate -expand -group {PIPELINE FLOW} -color Magenta -itemcolor Magenta -radix hexadecimal /tb_rv32i/CORE/m_pc
add wave -noupdate -expand -group {PIPELINE FLOW} -color Blue -itemcolor Blue -radix hexadecimal /tb_rv32i/CORE/m_instr
add wave -noupdate -expand -group {PIPELINE FLOW} -color Magenta -itemcolor Magenta -radix hexadecimal /tb_rv32i/CORE/w_pc
add wave -noupdate -expand -group {PIPELINE FLOW} -color Blue -itemcolor Blue -radix hexadecimal /tb_rv32i/CORE/w_instr

#=====================================================================
# HAZARD + FORWARDING : interlock, branch flush and the EX mux selects
#=====================================================================
add wave -noupdate -expand -group {HAZARD+FORWARD} -color Yellow -itemcolor Yellow /tb_rv32i/CORE/stall_w
add wave -noupdate -expand -group {HAZARD+FORWARD} -color Orange -itemcolor Orange /tb_rv32i/CORE/flush_w
add wave -noupdate -expand -group {HAZARD+FORWARD} /tb_rv32i/CORE/pcwrite_w
add wave -noupdate -expand -group {HAZARD+FORWARD} /tb_rv32i/CORE/ifidwrite_w
add wave -noupdate -expand -group {HAZARD+FORWARD} /tb_rv32i/CORE/idex_flush_w
add wave -noupdate -expand -group {HAZARD+FORWARD} -color {Medium Spring Green} -itemcolor {Medium Spring Green} -radix binary /tb_rv32i/CORE/fwd_a
add wave -noupdate -expand -group {HAZARD+FORWARD} -color {Medium Spring Green} -itemcolor {Medium Spring Green} -radix binary /tb_rv32i/CORE/fwd_b
add wave -noupdate -expand -group {HAZARD+FORWARD} -radix hexadecimal /tb_rv32i/CORE/branch_target_w
add wave -noupdate -expand -group {HAZARD+FORWARD} /tb_rv32i/CORE/m_brtaken

#=====================================================================
# IF : IFETCH (PC + ITCM ; contains the IF/ID boundary)
#=====================================================================
add wave -noupdate -group IFETCH /tb_rv32i/CORE/IFE/clk_i
add wave -noupdate -group IFETCH /tb_rv32i/CORE/IFE/rst_i
add wave -noupdate -group IFETCH /tb_rv32i/CORE/IFE/PCwrite_i
add wave -noupdate -group IFETCH /tb_rv32i/CORE/IFE/flush_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32i/CORE/IFE/branch_target_i
add wave -noupdate -group IFETCH -color Cyan -itemcolor Cyan -radix hexadecimal /tb_rv32i/CORE/IFE/next_pc_w
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32i/CORE/IFE/pc_q
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32i/CORE/IFE/itcm_addr_w
add wave -noupdate -group IFETCH -color Magenta -itemcolor Magenta -radix hexadecimal /tb_rv32i/CORE/IFE/pc_o
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32i/CORE/IFE/pc_plus4_o
add wave -noupdate -group IFETCH -color Blue -itemcolor Blue -radix hexadecimal /tb_rv32i/CORE/IFE/instruction_o

#=====================================================================
# ID : IDECODE (register file + immediates) ; WB write port
#=====================================================================
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32i/CORE/ID/instruction_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32i/CORE/ID/read_data1_o
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32i/CORE/ID/read_data2_o
add wave -noupdate -group IDECODE -color Navy -itemcolor Navy -radix hexadecimal /tb_rv32i/CORE/ID/SignExt_o
add wave -noupdate -group IDECODE -radix unsigned /tb_rv32i/CORE/rs1_id
add wave -noupdate -group IDECODE -radix unsigned /tb_rv32i/CORE/rs2_id
add wave -noupdate -group IDECODE -radix unsigned /tb_rv32i/CORE/rd_id
add wave -noupdate -group IDECODE /tb_rv32i/CORE/is_mul_id
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32i/CORE/ID/wb_write_data_i
add wave -noupdate -group IDECODE /tb_rv32i/CORE/ID/wb_regwrite_i
add wave -noupdate -group IDECODE -radix unsigned /tb_rv32i/CORE/ID/wb_rd_i
add wave -noupdate -group {REGISTER FILE} -radix hexadecimal /tb_rv32i/CORE/ID/RF_q

#=====================================================================
# ID : CONTROL decoder outputs
#=====================================================================
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32i/CORE/CTL/instruction_i
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32i/CORE/CTL/ALUOp_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/ALUSrc_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/RegWrite_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/MemRead_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/MemWrite_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/MemtoReg_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/Branch_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/Jal_ctrl_o
add wave -noupdate -group CONTROL /tb_rv32i/CORE/CTL/Jalr_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32i/CORE/CTL/UpperIm_ctrl_o

#=====================================================================
# ID/EX pipeline register outputs
#=====================================================================
add wave -noupdate -group {ID/EX reg} -radix hexadecimal /tb_rv32i/CORE/x_rd1
add wave -noupdate -group {ID/EX reg} -radix hexadecimal /tb_rv32i/CORE/x_rd2
add wave -noupdate -group {ID/EX reg} -radix hexadecimal /tb_rv32i/CORE/x_imm
add wave -noupdate -group {ID/EX reg} -radix unsigned /tb_rv32i/CORE/x_rs1
add wave -noupdate -group {ID/EX reg} -radix unsigned /tb_rv32i/CORE/x_rs2
add wave -noupdate -group {ID/EX reg} -radix unsigned /tb_rv32i/CORE/x_rd
add wave -noupdate -group {ID/EX reg} -radix hexadecimal /tb_rv32i/CORE/x_aluop
add wave -noupdate -group {ID/EX reg} /tb_rv32i/CORE/x_memread
add wave -noupdate -group {ID/EX reg} /tb_rv32i/CORE/x_regwrite
add wave -noupdate -group {ID/EX reg} /tb_rv32i/CORE/x_ismul

#=====================================================================
# EX : forwarding muxes + ALU + branch-target adder
#=====================================================================
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/read_data1_i
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/read_data2_i
add wave -noupdate -expand -group EXECUTE -radix binary /tb_rv32i/CORE/EXE/fwd_a_i
add wave -noupdate -expand -group EXECUTE -radix binary /tb_rv32i/CORE/EXE/fwd_b_i
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/exmem_fwd_i
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/memwb_fwd_i
add wave -noupdate -expand -group EXECUTE -color Magenta -itemcolor Magenta -radix hexadecimal /tb_rv32i/CORE/EXE/fwd_rs1_w
add wave -noupdate -expand -group EXECUTE -color Blue -itemcolor Blue -radix hexadecimal /tb_rv32i/CORE/EXE/fwd_rs2_w
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/ain_w
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/bin_w
add wave -noupdate -expand -group EXECUTE -color Cyan -itemcolor Cyan -radix hexadecimal /tb_rv32i/CORE/EXE/alu_res_o
add wave -noupdate -expand -group EXECUTE -color {Medium Spring Green} -itemcolor {Medium Spring Green} /tb_rv32i/CORE/EXE/brTaken_o
add wave -noupdate -expand -group EXECUTE -radix hexadecimal /tb_rv32i/CORE/EXE/addr_gen_o

#=====================================================================
# 2-stage multiplier : stage1 in EX, stage2 in MEM
#=====================================================================
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL1/a_i
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL1/b_i
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL1/P0_o
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL1/M_o
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL1/P3_o
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL2/P0_i
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL2/M_i
add wave -noupdate -group MULT -radix hexadecimal /tb_rv32i/CORE/MUL2/P3_i
add wave -noupdate -group MULT -color Cyan -itemcolor Cyan -radix decimal /tb_rv32i/CORE/MUL2/mul_res_o

#=====================================================================
# EX/MEM pipeline register outputs
#=====================================================================
add wave -noupdate -group {EX/MEM reg} -radix hexadecimal /tb_rv32i/CORE/m_alures
add wave -noupdate -group {EX/MEM reg} -radix hexadecimal /tb_rv32i/CORE/m_storedata
add wave -noupdate -group {EX/MEM reg} -radix hexadecimal /tb_rv32i/CORE/m_addrgen
add wave -noupdate -group {EX/MEM reg} -radix unsigned /tb_rv32i/CORE/m_rd
add wave -noupdate -group {EX/MEM reg} /tb_rv32i/CORE/m_branch
add wave -noupdate -group {EX/MEM reg} /tb_rv32i/CORE/m_memwrite
add wave -noupdate -group {EX/MEM reg} /tb_rv32i/CORE/m_regwrite
add wave -noupdate -group {EX/MEM reg} /tb_rv32i/CORE/m_ismul
add wave -noupdate -group {EX/MEM reg} /tb_rv32i/CORE/m_is_alu

#=====================================================================
# MEM : DTCM
#=====================================================================
add wave -noupdate -expand -group DMEMORY -radix unsigned /tb_rv32i/CORE/MEM/dtcm_addr_i
add wave -noupdate -expand -group DMEMORY -radix decimal /tb_rv32i/CORE/MEM/dtcm_data_wr_i
add wave -noupdate -expand -group DMEMORY /tb_rv32i/CORE/MEM/MemRead_ctrl_i
add wave -noupdate -expand -group DMEMORY -color Orange -itemcolor Orange /tb_rv32i/CORE/MEM/MemWrite_ctrl_i
add wave -noupdate -expand -group DMEMORY -radix decimal /tb_rv32i/CORE/MEM/dtcm_data_rd_o

#=====================================================================
# WB : MEM/WB register + write-back source mux
#=====================================================================
add wave -noupdate -expand -group WRITEBACK -radix hexadecimal /tb_rv32i/CORE/w_alures
add wave -noupdate -expand -group WRITEBACK -radix hexadecimal /tb_rv32i/CORE/w_mulres
add wave -noupdate -expand -group WRITEBACK -radix hexadecimal /tb_rv32i/CORE/w_dtcm
add wave -noupdate -expand -group WRITEBACK -radix unsigned /tb_rv32i/CORE/w_rd
add wave -noupdate -expand -group WRITEBACK /tb_rv32i/CORE/w_regwrite
add wave -noupdate -expand -group WRITEBACK /tb_rv32i/CORE/w_memtoreg
add wave -noupdate -expand -group WRITEBACK /tb_rv32i/CORE/w_ismul
add wave -noupdate -expand -group WRITEBACK -color Cyan -itemcolor Cyan -radix hexadecimal /tb_rv32i/CORE/wb_data

TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 260
configure wave -valuecolwidth 130
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -timelineunits ps
update
