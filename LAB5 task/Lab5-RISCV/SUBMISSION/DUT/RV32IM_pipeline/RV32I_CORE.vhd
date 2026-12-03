--============================================================================
-- Copyright 2026 Hananya Ribo
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- Top Level Structural Model for the 5-stage PIPELINED RISC-V RV32IM Core (Fig.7)
--   Stages: IF -> ID -> EX -> MEM -> WB
--   * Full forwarding (forwarding_unit) into EX
--   * Combinational interlock (stall_unit) for the load/mul-use hazard
--   * 2-stage 16-bit multiplier (MULT) : stage1 in EX, stage2 in MEM
--   * Conditional branches / jumps resolved in stage 4 (MEM) -> 3-cycle flush
--   * STCNT_o (stalls), FHCNT_o (flushes), BPADDR_i (signal-tap breakpoint)
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
use ieee.std_logic_unsigned.all;
USE work.cond_compilation_package.all;
USE work.const_package.all;
USE work.aux_package.all;


ENTITY RV32I_CORE IS
	generic(
			WORD_GRANULARITY 	: boolean 	:= G_WORD_GRANULARITY;
	    MODELSIM 					: integer 	:= G_MODELSIM;
			DATA_BUS_WIDTH 		: integer 	:= 32;
			ITCM_ADDR_WIDTH 	: integer 	:= G_ADDRWIDTH;
			DTCM_ADDR_WIDTH 	: integer 	:= G_ADDRWIDTH;
			PC_WIDTH 					: integer 	:= G_PC_WIDTH;
			MA_WIDTH 					: integer 	:= G_MA_WIDTH;
			DATA_WORDS_NUM 		: integer 	:= G_DATA_WORDSNUM;
			CLK_CNT_WIDTH 		: integer 	:= 16
	);
	PORT(
		--Inputs
		rst_i		 					:IN	STD_LOGIC;
		clk_i							:IN	STD_LOGIC;
		BPADDR_i						:IN	STD_LOGIC_VECTOR(7 DOWNTO 0);	-- breakpoint addr (SW7-0)

		--Outputs (used also for Signal-Tap auxiliary pins)
		pc_o							:OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		instruction_o			:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

		RegWrite_ctrl_o		:OUT 	STD_LOGIC;
		MemWrite_ctrl_o		:OUT 	STD_LOGIC;
		Branch_ctrl_o			:OUT 	STD_LOGIC;

		read_data1_o 			:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		read_data2_o 			:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		write_data_o			:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

		alu_res_o 				:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		brTaken_o					:OUT 	STD_LOGIC;

		dtcm_addr_o				:OUT 	STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
		dtcm_data_wr_o		:OUT 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		dtcm_data_rd_o		:OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

		CLKCNT_o				:OUT	STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 DOWNTO 0);
		STCNT_o						:OUT	STD_LOGIC_VECTOR(7 DOWNTO 0);	-- stall  counter
		FHCNT_o						:OUT	STD_LOGIC_VECTOR(7 DOWNTO 0);	-- flush  counter

		--Figure-8 per-stage Signal-Tap taps + breakpoint trigger
		IFpc_o						:OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		IFinstruction_o		:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		IDpc_o						:OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		IDinstruction_o		:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		EXpc_o						:OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		EXinstruction_o		:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		MEMpc_o						:OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		MEMinstruction_o		:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		WBpc_o						:OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		WBinstruction_o		:OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		STRIGGER_o				:OUT	STD_LOGIC
	);
END RV32I_CORE;
--============================================================================
ARCHITECTURE structure OF RV32I_CORE IS
	-- clock
	SIGNAL mclk_w 				: STD_LOGIC;
	-- internal active-high reset (see the polarity adapter below)
	SIGNAL rst_w					: STD_LOGIC;

	-- IF stage
	SIGNAL pc_if					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc4_if					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL instr_if				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

	-- ID stage : control
	SIGNAL c_link					: STD_LOGIC;	-- RegDst (jal/jalr link write)
	SIGNAL c_alusrc				: STD_LOGIC;
	SIGNAL c_memtoreg			: STD_LOGIC;
	SIGNAL c_regwrite			: STD_LOGIC;
	SIGNAL c_memread			: STD_LOGIC;
	SIGNAL c_memwrite			: STD_LOGIC;
	SIGNAL c_branch				: STD_LOGIC;
	SIGNAL c_jal					: STD_LOGIC;
	SIGNAL c_jalr					: STD_LOGIC;
	SIGNAL c_upperim			: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL c_aluop				: STD_LOGIC_VECTOR(4 DOWNTO 0);
	-- ID stage : datapath
	SIGNAL rd1_id					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL rd2_id					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL imm_id					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL rs1_id					: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL rs2_id					: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL rd_id					: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL is_mul_id			: STD_LOGIC;

	-- ID/EX register outputs
	SIGNAL x_rd1					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL x_rd2					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL x_imm					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL x_pc						: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL x_pc4					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL x_rs1					: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL x_rs2					: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL x_rd						: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL x_aluop				: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL x_alusrc				: STD_LOGIC;
	SIGNAL x_upperim			: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL x_memread			: STD_LOGIC;
	SIGNAL x_memwrite			: STD_LOGIC;
	SIGNAL x_branch				: STD_LOGIC;
	SIGNAL x_jal					: STD_LOGIC;
	SIGNAL x_jalr					: STD_LOGIC;
	SIGNAL x_regwrite			: STD_LOGIC;
	SIGNAL x_memtoreg			: STD_LOGIC;
	SIGNAL x_link					: STD_LOGIC;
	SIGNAL x_ismul				: STD_LOGIC;

	-- EX stage
	SIGNAL fwd_a					: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL fwd_b					: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL ex_brtaken			: STD_LOGIC;
	SIGNAL ex_alures			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL ex_addrgen			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL ex_fwdrs1			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL ex_fwdrs2			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL ex_p0					: STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL ex_m						: STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL ex_p3					: STD_LOGIC_VECTOR(17 DOWNTO 0);

	-- EX/MEM register outputs
	SIGNAL m_alures				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL m_brtaken			: STD_LOGIC;
	SIGNAL m_addrgen			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL m_storedata		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL m_rd						: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL m_pc						: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL m_pc4					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL m_p0						: STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL m_m						: STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL m_p3						: STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL m_memread			: STD_LOGIC;
	SIGNAL m_memwrite			: STD_LOGIC;
	SIGNAL m_branch				: STD_LOGIC;
	SIGNAL m_jal					: STD_LOGIC;
	SIGNAL m_jalr					: STD_LOGIC;
	SIGNAL m_regwrite			: STD_LOGIC;
	SIGNAL m_memtoreg			: STD_LOGIC;
	SIGNAL m_link					: STD_LOGIC;
	SIGNAL m_ismul				: STD_LOGIC;

	-- MEM stage
	SIGNAL dtcm_addr_w		: STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
	SIGNAL dtcm_rd_w			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL mulres_mem			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL m_is_alu				: STD_LOGIC;
	SIGNAL flush_w				: STD_LOGIC;
	SIGNAL branch_target_w: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);

	-- MEM/WB register outputs
	SIGNAL w_alures				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL w_mulres				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL w_dtcm					: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL w_rd						: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL w_pc4					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL w_regwrite			: STD_LOGIC;
	SIGNAL w_memtoreg			: STD_LOGIC;
	SIGNAL w_link					: STD_LOGIC;
	SIGNAL w_ismul				: STD_LOGIC;

	-- WB stage
	SIGNAL wb_data				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

	-- instruction/PC shadow pipeline for Figure-8 per-stage taps (debug-only)
	SIGNAL x_instr				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL m_instr				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL w_instr				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL w_pc						: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);

	-- hazard / interlock
	SIGNAL pcwrite_w			: STD_LOGIC;
	SIGNAL ifidwrite_w		: STD_LOGIC;
	SIGNAL stall_w				: STD_LOGIC;
	SIGNAL idex_flush_w		: STD_LOGIC;

	-- counters
	SIGNAL mclk_cnt_q			: STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 DOWNTO 0);
	SIGNAL stcnt_q				: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL fhcnt_q				: STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	--=======================================
	-- PLL module connection
	--=======================================
	G0:
	if (MODELSIM = 0) generate
	  MCLK: PLL
		PORT MAP ( inclk0 => clk_i, c0 => mclk_w );
	else generate
		mclk_w <= clk_i;
	end generate;

	--=======================================
	-- Reset polarity adapter
	--   Fig.8 puts rst_i on KEY0.  On the DE2-115 a KEY idles HIGH and pulses
	--   LOW when pressed, while the core resets on a HIGH level - so on the
	--   board the pin must be inverted, otherwise the CPU sits in reset forever.
	--   In ModelSim the testbench already drives an active-high reset, so the
	--   raw polarity is kept there.
	--=======================================
	G_RSTPOL:
	if (MODELSIM = 0) generate
		rst_w <= NOT rst_i;		-- FPGA : KEY0 is active-low
	else generate
		rst_w <= rst_i;				-- ModelSim : testbench drives active-high
	end generate;

	--===========================================
	-- IF : IFETCH (PC + ITCM ; contains IF/ID boundary)
	--===========================================
	IFE : Ifetch
	generic map(
		WORD_GRANULARITY	=> WORD_GRANULARITY,
		DATA_BUS_WIDTH		=> DATA_BUS_WIDTH,
		PC_WIDTH					=> PC_WIDTH,
		ITCM_ADDR_WIDTH		=> ITCM_ADDR_WIDTH,
		WORDS_NUM					=> DATA_WORDS_NUM
	)
	PORT MAP (
		clk_i 					=> mclk_w,
		rst_i 					=> rst_w,
		PCwrite_i				=> pcwrite_w,
		IFIDwrite_i			=> ifidwrite_w,
		flush_i					=> flush_w,
		branch_target_i	=> branch_target_w,
		pc_o 						=> pc_if,
		pc_plus4_o	 		=> pc4_if,
		instruction_o 	=> instr_if
	);

	--=======================================
	-- ID : CONTROL + IDECODE
	--=======================================
	CTL: control
	PORT MAP (
		instruction_i 		=> instr_if,
		RegDst_ctrl_o			=> c_link,
		ALUSrc_ctrl_o 		=> c_alusrc,
		MemtoReg_ctrl_o 	=> c_memtoreg,
		RegWrite_ctrl_o 	=> c_regwrite,
		MemRead_ctrl_o 		=> c_memread,
		MemWrite_ctrl_o 	=> c_memwrite,
		Branch_ctrl_o 		=> c_branch,
		Jal_ctrl_o 				=> c_jal,
		Jalr_ctrl_o				=> c_jalr,
		UpperIm_ctrl_o 		=> c_upperim,
		ALUOp_ctrl_o 			=> c_aluop
	);

	ID : Idecode
	generic map(
		PC_WIDTH				=> PC_WIDTH,
		DATA_BUS_WIDTH	=> DATA_BUS_WIDTH
	)
	PORT MAP (
		clk_i 					=> mclk_w,
		rst_i 					=> rst_w,
		instruction_i 	=> instr_if,
		wb_write_data_i	=> wb_data,
		wb_regwrite_i		=> w_regwrite,
		wb_rd_i					=> w_rd,
		read_data1_o 		=> rd1_id,
		read_data2_o 		=> rd2_id,
		SignExt_o 			=> imm_id
	);

	rs1_id		<= instr_if(19 DOWNTO 15);
	rs2_id		<= instr_if(24 DOWNTO 20);
	rd_id			<= instr_if(11 DOWNTO 7);
	is_mul_id	<= '1' WHEN c_aluop = ALU_MUL ELSE '0';

	--=======================================
	-- ID/EX pipeline register
	--=======================================
	idex_flush_w <= stall_w OR flush_w;	-- stall bubble OR branch flush

	IDEX : reg_id_ex
	generic map( DATA_BUS_WIDTH => DATA_BUS_WIDTH, PC_WIDTH => PC_WIDTH )
	PORT MAP (
		clk_i => mclk_w, rst_i => rst_w, flush_i => idex_flush_w,
		rd1_i => rd1_id, rd2_i => rd2_id, imm_i => imm_id,
		pc_i => pc_if, pc4_i => pc4_if,
		rs1_i => rs1_id, rs2_i => rs2_id, rd_i => rd_id,
		aluop_i => c_aluop, alusrc_i => c_alusrc, upperim_i => c_upperim,
		memread_i => c_memread, memwrite_i => c_memwrite, branch_i => c_branch,
		jal_i => c_jal, jalr_i => c_jalr,
		regwrite_i => c_regwrite, memtoreg_i => c_memtoreg, link_i => c_link, is_mul_i => is_mul_id,
		rd1_o => x_rd1, rd2_o => x_rd2, imm_o => x_imm,
		pc_o => x_pc, pc4_o => x_pc4,
		rs1_o => x_rs1, rs2_o => x_rs2, rd_o => x_rd,
		aluop_o => x_aluop, alusrc_o => x_alusrc, upperim_o => x_upperim,
		memread_o => x_memread, memwrite_o => x_memwrite, branch_o => x_branch,
		jal_o => x_jal, jalr_o => x_jalr,
		regwrite_o => x_regwrite, memtoreg_o => x_memtoreg, link_o => x_link, is_mul_o => x_ismul
	);

	--=======================================
	-- EX : forwarding unit + EXECUTE + multiplier stage 1
	--=======================================
	FWD : forwarding_unit
	PORT MAP (
		idex_rs1_i => x_rs1, idex_rs2_i => x_rs2,
		exmem_rd_i => m_rd, exmem_regwrite_i => m_regwrite, exmem_is_alu_i => m_is_alu,
		memwb_rd_i => w_rd, memwb_regwrite_i => w_regwrite,
		fwd_a_o => fwd_a, fwd_b_o => fwd_b
	);

	EXE : Execute
	generic map( DATA_BUS_WIDTH => DATA_BUS_WIDTH, PC_WIDTH => PC_WIDTH )
	PORT MAP (
		read_data1_i => x_rd1, read_data2_i => x_rd2, sign_extend_i => x_imm,
		UpperIm_ctrl_i => x_upperim, ALUOp_ctrl_i => x_aluop, ALUSrc_ctrl_i => x_alusrc,
		pc_i => x_pc,
		exmem_fwd_i => m_alures, memwb_fwd_i => wb_data,
		fwd_a_i => fwd_a, fwd_b_i => fwd_b,
		brTaken_o => ex_brtaken, alu_res_o => ex_alures, addr_gen_o => ex_addrgen,
		fwd_rs1_o => ex_fwdrs1, fwd_rs2_o => ex_fwdrs2
	);

	MUL1 : mult_stage1
	generic map( DATA_BUS_WIDTH => DATA_BUS_WIDTH )
	PORT MAP ( a_i => ex_fwdrs1, b_i => ex_fwdrs2, P0_o => ex_p0, M_o => ex_m, P3_o => ex_p3 );

	--=======================================
	-- EX/MEM pipeline register
	--=======================================
	EXMEM : reg_ex_mem
	generic map( DATA_BUS_WIDTH => DATA_BUS_WIDTH, PC_WIDTH => PC_WIDTH )
	PORT MAP (
		clk_i => mclk_w, rst_i => rst_w, flush_i => flush_w,
		alu_res_i => ex_alures, brtaken_i => ex_brtaken, addr_gen_i => ex_addrgen,
		store_data_i => ex_fwdrs2, rd_i => x_rd, pc_i => x_pc, pc4_i => x_pc4,
		p0_i => ex_p0, m_i => ex_m, p3_i => ex_p3,
		memread_i => x_memread, memwrite_i => x_memwrite, branch_i => x_branch,
		jal_i => x_jal, jalr_i => x_jalr,
		regwrite_i => x_regwrite, memtoreg_i => x_memtoreg, link_i => x_link, is_mul_i => x_ismul,
		alu_res_o => m_alures, brtaken_o => m_brtaken, addr_gen_o => m_addrgen,
		store_data_o => m_storedata, rd_o => m_rd, pc_o => m_pc, pc4_o => m_pc4,
		p0_o => m_p0, m_o => m_m, p3_o => m_p3,
		memread_o => m_memread, memwrite_o => m_memwrite, branch_o => m_branch,
		jal_o => m_jal, jalr_o => m_jalr,
		regwrite_o => m_regwrite, memtoreg_o => m_memtoreg, link_o => m_link, is_mul_o => m_ismul
	);

	--=======================================
	-- MEM : DTCM + multiplier stage 2 + branch resolution / flush
	--=======================================
	G1:
	if (WORD_GRANULARITY = True) generate
		dtcm_addr_w	<= m_alures(MA_WIDTH-1 DOWNTO 2);
	elsif (WORD_GRANULARITY = False) generate
		dtcm_addr_w	<= m_alures(MA_WIDTH-1 DOWNTO 0);
	end generate;

	MEM : dmemory
	generic map(
		DATA_BUS_WIDTH		=> DATA_BUS_WIDTH,
		DTCM_ADDR_WIDTH		=> DTCM_ADDR_WIDTH,
		WORDS_NUM					=> DATA_WORDS_NUM
	)
	PORT MAP (
		clk_i 						=> mclk_w,
		rst_i 						=> rst_w,
		dtcm_addr_i 			=> dtcm_addr_w,
		dtcm_data_wr_i 		=> m_storedata,
		MemRead_ctrl_i 		=> m_memread,
		MemWrite_ctrl_i 	=> m_memwrite,
		dtcm_data_rd_o 		=> dtcm_rd_w
	);

	MUL2 : mult_stage2
	generic map( DATA_BUS_WIDTH => DATA_BUS_WIDTH )
	PORT MAP ( P0_i => m_p0, M_i => m_m, P3_i => m_p3, mul_res_o => mulres_mem );

	-- branch / jump resolution (stage 4)
	flush_w					<= (m_branch AND m_brtaken) OR m_jal OR m_jalr;
	branch_target_w	<=	m_alures(PC_WIDTH-1 DOWNTO 0)	WHEN m_jalr = '1' ELSE	-- jalr target
											m_addrgen;																							-- branch/jal target

	-- only an ALU result is forwardable from EX/MEM (loads/mul are not ready here)
	m_is_alu <= m_regwrite AND (NOT m_memtoreg) AND (NOT m_ismul) AND (NOT m_link);

	--=======================================
	-- MEM/WB pipeline register
	--=======================================
	MEMWB : reg_mem_wb
	generic map( DATA_BUS_WIDTH => DATA_BUS_WIDTH, PC_WIDTH => PC_WIDTH )
	PORT MAP (
		clk_i => mclk_w, rst_i => rst_w,
		alu_res_i => m_alures, mul_res_i => mulres_mem, dtcm_data_i => dtcm_rd_w,
		rd_i => m_rd, pc4_i => m_pc4,
		regwrite_i => m_regwrite, memtoreg_i => m_memtoreg, link_i => m_link, is_mul_i => m_ismul,
		alu_res_o => w_alures, mul_res_o => w_mulres, dtcm_data_o => w_dtcm,
		rd_o => w_rd, pc4_o => w_pc4,
		regwrite_o => w_regwrite, memtoreg_o => w_memtoreg, link_o => w_link, is_mul_o => w_ismul
	);

	--=======================================
	-- WB : write-back source mux
	--=======================================
	wb_data <=	w_dtcm											WHEN	w_memtoreg = '1'	ELSE	-- load
						w_mulres										WHEN	w_ismul = '1'			ELSE	-- mul
						(ZEROS_DBUS2PCADDR & w_pc4)	WHEN	w_link = '1'			ELSE	-- jal/jalr link (pc+4)
						w_alures;																								-- alu

	--=======================================
	-- Stall Condition Unit (interlock)
	--=======================================
	HAZ : stall_unit
	PORT MAP (
		ifid_rs1_i => rs1_id, ifid_rs2_i => rs2_id,
		idex_rd_i => x_rd, idex_memread_i => x_memread, idex_is_mul_i => x_ismul,
		exmem_rd_i => m_rd, memwb_rd_i => w_rd,
		pcwrite_o => pcwrite_w, ifidwrite_o => ifidwrite_w, stall_o => stall_w
	);

	--=======================================
	-- Counters : CLKCNT, STCNT (stalls), FHCNT (flushes)
	--=======================================
	process (mclk_w , rst_w)
	begin
		if rst_w = '1' then
			mclk_cnt_q	<= (others => '0');
			stcnt_q			<= (others => '0');
			fhcnt_q			<= (others => '0');
		elsif rising_edge(mclk_w) then
			mclk_cnt_q	<= mclk_cnt_q + '1';
			if stall_w = '1' then
				stcnt_q <= stcnt_q + '1';
			end if;
			if flush_w = '1' then
				fhcnt_q <= fhcnt_q + '1';
			end if;
		end if;
	end process;

	--=======================================
	-- Instruction + PC shadow pipeline (Figure-8 per-stage taps; debug-only).
	-- Mirrors the bubble behaviour of reg_id_ex (idex_flush_w) and reg_ex_mem
	-- (flush_w) so each stage's instruction aligns with that stage's PC.
	--=======================================
	process (mclk_w, rst_w)
	begin
		if rst_w = '1' then
			x_instr <= (others => '0'); m_instr <= (others => '0');
			w_instr <= (others => '0'); w_pc    <= (others => '0');
		elsif rising_edge(mclk_w) then
			if idex_flush_w = '1' then x_instr <= (others => '0'); else x_instr <= instr_if; end if;	-- ID->EX
			if flush_w      = '1' then m_instr <= (others => '0'); else m_instr <= x_instr;  end if;	-- EX->MEM
			w_instr <= m_instr;	-- MEM->WB (never flushed)
			w_pc    <= m_pc;
		end if;
	end process;

---------------------------------------------------------------------------------------
-- Copying out important signals for Verification and FPGA Validation (Signal-TAP)
---------------------------------------------------------------------------------------
	pc_o							<=	pc_if;									-- IF
	instruction_o 		<= 	instr_if;								-- IF/ID

	RegWrite_ctrl_o 	<= 	w_regwrite;							-- WB (actual reg write)
	MemWrite_ctrl_o 	<= 	m_memwrite;							-- MEM (actual DTCM write)
	Branch_ctrl_o 		<= 	m_branch;								-- MEM (resolution)

	read_data1_o 			<= 	rd1_id;									-- ID
	read_data2_o 			<= 	rd2_id;									-- ID
	write_data_o  		<= 	wb_data;								-- WB

	alu_res_o 				<= 	ex_alures;							-- EX
	brTaken_o 				<= 	m_brtaken;							-- MEM

	dtcm_addr_o 			<= 	dtcm_addr_w;						-- MEM
	dtcm_data_wr_o 		<= 	m_storedata;						-- MEM
	dtcm_data_rd_o		<=	dtcm_rd_w;							-- MEM

	CLKCNT_o				<=	mclk_cnt_q;
	STCNT_o						<=	stcnt_q;
	FHCNT_o						<=	fhcnt_q;

	--Figure-8 per-stage taps (IF & ID share the IF/ID boundary in this uArch)
	IFpc_o		<= pc_if;	IFinstruction_o  <= instr_if;
	IDpc_o		<= pc_if;	IDinstruction_o  <= instr_if;
	EXpc_o		<= x_pc;	EXinstruction_o  <= x_instr;
	MEMpc_o		<= m_pc;	MEMinstruction_o <= m_instr;
	WBpc_o		<= w_pc;	WBinstruction_o  <= w_instr;
	--Signal-Tap breakpoint trigger : IF word-address == BPADDR_i (word granularity)
	STRIGGER_o	<= '1' WHEN pc_if(9 DOWNTO 2) = BPADDR_i ELSE '0';
---------------------------------------------------------------------------------------

END structure;
