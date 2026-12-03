--============================================================================
-- Copyright 2026 Hananya Ribo
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- Pipeline boundary registers for the 5-stage RV32IM core (Fig.7).
--   reg_id_ex  : ID  -> EX   (flush_i injects a bubble: stall OR branch flush)
--   reg_ex_mem : EX  -> MEM  (flush_i injects a bubble: branch flush)
--   reg_mem_wb : MEM -> WB   (never flushed; the MEM instruction always commits)
-- Note: the IF/ID boundary is realised inside IFETCH (the synchronous ITCM
--       address register is the twin of the PC register), so it is not a
--       separate entity here.
-- Control travels down the pipe in shrinking groups:
--   EX-group {ALUOp, ALUSrc, UpperIm}
--   M-group  {MemRead, MemWrite, Branch, Jal, Jalr}
--   WB-group {RegWrite, MemtoReg, Link, is_mul}
--============================================================================

--============================================================================
-- ID/EX register
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY reg_id_ex IS
	generic(
		DATA_BUS_WIDTH	: integer := 32;
		PC_WIDTH		: integer := 13
	);
	PORT(
		clk_i		: IN STD_LOGIC;
		rst_i		: IN STD_LOGIC;
		flush_i		: IN STD_LOGIC;
		--Data in
		rd1_i		: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rd2_i		: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		imm_i		: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		pc_i		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc4_i		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		rs1_i		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		rs2_i		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		rd_i		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		--Control in : EX-group
		aluop_i		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		alusrc_i	: IN STD_LOGIC;
		upperim_i	: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		--Control in : M-group
		memread_i	: IN STD_LOGIC;
		memwrite_i	: IN STD_LOGIC;
		branch_i	: IN STD_LOGIC;
		jal_i		: IN STD_LOGIC;
		jalr_i		: IN STD_LOGIC;
		--Control in : WB-group
		regwrite_i	: IN STD_LOGIC;
		memtoreg_i	: IN STD_LOGIC;
		link_i		: IN STD_LOGIC;
		is_mul_i	: IN STD_LOGIC;

		--Data out
		rd1_o		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rd2_o		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		imm_o		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		pc_o		: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc4_o		: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		rs1_o		: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		rs2_o		: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		rd_o		: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		--Control out
		aluop_o		: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		alusrc_o	: OUT STD_LOGIC;
		upperim_o	: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		memread_o	: OUT STD_LOGIC;
		memwrite_o	: OUT STD_LOGIC;
		branch_o	: OUT STD_LOGIC;
		jal_o		: OUT STD_LOGIC;
		jalr_o		: OUT STD_LOGIC;
		regwrite_o	: OUT STD_LOGIC;
		memtoreg_o	: OUT STD_LOGIC;
		link_o		: OUT STD_LOGIC;
		is_mul_o	: OUT STD_LOGIC
	);
END reg_id_ex;

ARCHITECTURE behavior OF reg_id_ex IS
BEGIN
	PROCESS(clk_i, rst_i)
	BEGIN
		IF rst_i = '1' THEN
			rd1_o <= (OTHERS=>'0'); rd2_o <= (OTHERS=>'0'); imm_o <= (OTHERS=>'0');
			pc_o  <= (OTHERS=>'0'); pc4_o <= (OTHERS=>'0');
			rs1_o <= (OTHERS=>'0'); rs2_o <= (OTHERS=>'0'); rd_o <= (OTHERS=>'0');
			aluop_o <= (OTHERS=>'0'); alusrc_o <= '0'; upperim_o <= (OTHERS=>'0');
			memread_o <= '0'; memwrite_o <= '0'; branch_o <= '0'; jal_o <= '0'; jalr_o <= '0';
			regwrite_o <= '0'; memtoreg_o <= '0'; link_o <= '0'; is_mul_o <= '0';
		ELSIF rising_edge(clk_i) THEN
			IF flush_i = '1' THEN	-- bubble : data don't-care (zeroed), all control cleared
				rd1_o <= (OTHERS=>'0'); rd2_o <= (OTHERS=>'0'); imm_o <= (OTHERS=>'0');
				pc_o  <= (OTHERS=>'0'); pc4_o <= (OTHERS=>'0');
				rs1_o <= (OTHERS=>'0'); rs2_o <= (OTHERS=>'0'); rd_o <= (OTHERS=>'0');
				aluop_o <= (OTHERS=>'0'); alusrc_o <= '0'; upperim_o <= (OTHERS=>'0');
				memread_o <= '0'; memwrite_o <= '0'; branch_o <= '0'; jal_o <= '0'; jalr_o <= '0';
				regwrite_o <= '0'; memtoreg_o <= '0'; link_o <= '0'; is_mul_o <= '0';
			ELSE
				rd1_o <= rd1_i; rd2_o <= rd2_i; imm_o <= imm_i;
				pc_o  <= pc_i;  pc4_o <= pc4_i;
				rs1_o <= rs1_i; rs2_o <= rs2_i; rd_o <= rd_i;
				aluop_o <= aluop_i; alusrc_o <= alusrc_i; upperim_o <= upperim_i;
				memread_o <= memread_i; memwrite_o <= memwrite_i; branch_o <= branch_i;
				jal_o <= jal_i; jalr_o <= jalr_i;
				regwrite_o <= regwrite_i; memtoreg_o <= memtoreg_i; link_o <= link_i;
				is_mul_o <= is_mul_i;
			END IF;
		END IF;
	END PROCESS;
END behavior;

--============================================================================
-- EX/MEM register
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY reg_ex_mem IS
	generic(
		DATA_BUS_WIDTH	: integer := 32;
		PC_WIDTH		: integer := 13
	);
	PORT(
		clk_i		: IN STD_LOGIC;
		rst_i		: IN STD_LOGIC;
		flush_i		: IN STD_LOGIC;
		--Data in
		alu_res_i	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		brtaken_i	: IN STD_LOGIC;
		addr_gen_i	: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		store_data_i: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rd_i		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		pc_i		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc4_i		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		p0_i		: IN STD_LOGIC_VECTOR(17 DOWNTO 0);
		m_i			: IN STD_LOGIC_VECTOR(17 DOWNTO 0);
		p3_i		: IN STD_LOGIC_VECTOR(17 DOWNTO 0);
		--Control in : M-group
		memread_i	: IN STD_LOGIC;
		memwrite_i	: IN STD_LOGIC;
		branch_i	: IN STD_LOGIC;
		jal_i		: IN STD_LOGIC;
		jalr_i		: IN STD_LOGIC;
		--Control in : WB-group
		regwrite_i	: IN STD_LOGIC;
		memtoreg_i	: IN STD_LOGIC;
		link_i		: IN STD_LOGIC;
		is_mul_i	: IN STD_LOGIC;

		--Data out
		alu_res_o	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		brtaken_o	: OUT STD_LOGIC;
		addr_gen_o	: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		store_data_o: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rd_o		: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		pc_o		: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc4_o		: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		p0_o		: OUT STD_LOGIC_VECTOR(17 DOWNTO 0);
		m_o			: OUT STD_LOGIC_VECTOR(17 DOWNTO 0);
		p3_o		: OUT STD_LOGIC_VECTOR(17 DOWNTO 0);
		--Control out
		memread_o	: OUT STD_LOGIC;
		memwrite_o	: OUT STD_LOGIC;
		branch_o	: OUT STD_LOGIC;
		jal_o		: OUT STD_LOGIC;
		jalr_o		: OUT STD_LOGIC;
		regwrite_o	: OUT STD_LOGIC;
		memtoreg_o	: OUT STD_LOGIC;
		link_o		: OUT STD_LOGIC;
		is_mul_o	: OUT STD_LOGIC
	);
END reg_ex_mem;

ARCHITECTURE behavior OF reg_ex_mem IS
BEGIN
	PROCESS(clk_i, rst_i)
	BEGIN
		IF rst_i = '1' THEN
			alu_res_o <= (OTHERS=>'0'); brtaken_o <= '0'; addr_gen_o <= (OTHERS=>'0');
			store_data_o <= (OTHERS=>'0'); rd_o <= (OTHERS=>'0');
			pc_o <= (OTHERS=>'0'); pc4_o <= (OTHERS=>'0');
			p0_o <= (OTHERS=>'0'); m_o <= (OTHERS=>'0'); p3_o <= (OTHERS=>'0');
			memread_o <= '0'; memwrite_o <= '0'; branch_o <= '0'; jal_o <= '0'; jalr_o <= '0';
			regwrite_o <= '0'; memtoreg_o <= '0'; link_o <= '0'; is_mul_o <= '0';
		ELSIF rising_edge(clk_i) THEN
			IF flush_i = '1' THEN	-- bubble : clear all control (no mem/reg write)
				alu_res_o <= (OTHERS=>'0'); brtaken_o <= '0'; addr_gen_o <= (OTHERS=>'0');
				store_data_o <= (OTHERS=>'0'); rd_o <= (OTHERS=>'0');
				pc_o <= (OTHERS=>'0'); pc4_o <= (OTHERS=>'0');
				p0_o <= (OTHERS=>'0'); m_o <= (OTHERS=>'0'); p3_o <= (OTHERS=>'0');
				memread_o <= '0'; memwrite_o <= '0'; branch_o <= '0'; jal_o <= '0'; jalr_o <= '0';
				regwrite_o <= '0'; memtoreg_o <= '0'; link_o <= '0'; is_mul_o <= '0';
			ELSE
				alu_res_o <= alu_res_i; brtaken_o <= brtaken_i; addr_gen_o <= addr_gen_i;
				store_data_o <= store_data_i; rd_o <= rd_i;
				pc_o <= pc_i; pc4_o <= pc4_i;
				p0_o <= p0_i; m_o <= m_i; p3_o <= p3_i;
				memread_o <= memread_i; memwrite_o <= memwrite_i; branch_o <= branch_i;
				jal_o <= jal_i; jalr_o <= jalr_i;
				regwrite_o <= regwrite_i; memtoreg_o <= memtoreg_i; link_o <= link_i;
				is_mul_o <= is_mul_i;
			END IF;
		END IF;
	END PROCESS;
END behavior;

--============================================================================
-- MEM/WB register
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY reg_mem_wb IS
	generic(
		DATA_BUS_WIDTH	: integer := 32;
		PC_WIDTH		: integer := 13
	);
	PORT(
		clk_i		: IN STD_LOGIC;
		rst_i		: IN STD_LOGIC;
		--Data in
		alu_res_i	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		mul_res_i	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		dtcm_data_i	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rd_i		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		pc4_i		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		--Control in : WB-group
		regwrite_i	: IN STD_LOGIC;
		memtoreg_i	: IN STD_LOGIC;
		link_i		: IN STD_LOGIC;
		is_mul_i	: IN STD_LOGIC;

		--Data out
		alu_res_o	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		mul_res_o	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		dtcm_data_o	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rd_o		: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		pc4_o		: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		--Control out
		regwrite_o	: OUT STD_LOGIC;
		memtoreg_o	: OUT STD_LOGIC;
		link_o		: OUT STD_LOGIC;
		is_mul_o	: OUT STD_LOGIC
	);
END reg_mem_wb;

ARCHITECTURE behavior OF reg_mem_wb IS
BEGIN
	PROCESS(clk_i, rst_i)
	BEGIN
		IF rst_i = '1' THEN
			alu_res_o <= (OTHERS=>'0'); mul_res_o <= (OTHERS=>'0'); dtcm_data_o <= (OTHERS=>'0');
			rd_o <= (OTHERS=>'0'); pc4_o <= (OTHERS=>'0');
			regwrite_o <= '0'; memtoreg_o <= '0'; link_o <= '0'; is_mul_o <= '0';
		ELSIF rising_edge(clk_i) THEN
			alu_res_o <= alu_res_i; mul_res_o <= mul_res_i; dtcm_data_o <= dtcm_data_i;
			rd_o <= rd_i; pc4_o <= pc4_i;
			regwrite_o <= regwrite_i; memtoreg_o <= memtoreg_i; link_o <= link_i;
			is_mul_o <= is_mul_i;
		END IF;
	END PROCESS;
END behavior;
