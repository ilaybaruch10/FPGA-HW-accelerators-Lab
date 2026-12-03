---------------------------------------------------------------------------------------------
-- Copyright 2026 Hananya Ribo
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- Component declarations for the 5-stage PIPELINED RV32IM core.
---------------------------------------------------------------------------------------------
library IEEE;
use ieee.std_logic_1164.all;
USE work.cond_compilation_package.all;


package aux_package is

	component RV32I_CORE is
		generic(
			WORD_GRANULARITY 	: boolean 	:= G_WORD_GRANULARITY;
	    MODELSIM 					: integer 	:= G_MODELSIM;
			DATA_BUS_WIDTH 		: integer 	:= 32;
			ITCM_ADDR_WIDTH 	: integer 	:= G_ADDRWIDTH;
			DTCM_ADDR_WIDTH 	: integer 	:= G_ADDRWIDTH;
			PC_WIDTH 					: integer 	:= 10;
			MA_WIDTH 					: integer 	:= 10;
			DATA_WORDS_NUM 		: integer 	:= G_DATA_WORDSNUM;
			CLK_CNT_WIDTH 		: integer 	:= 16
		);
		PORT(
			--Inputs
			rst_i		 					:IN	STD_LOGIC;
			clk_i							:IN	STD_LOGIC;
			BPADDR_i						:IN	STD_LOGIC_VECTOR(7 DOWNTO 0);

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
			STCNT_o						:OUT	STD_LOGIC_VECTOR(7 DOWNTO 0);
			FHCNT_o						:OUT	STD_LOGIC_VECTOR(7 DOWNTO 0);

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
	end component;
---------------------------------------------------------
	component control is
		PORT(
		--Inputs
		instruction_i 		: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);

		--Outputs
		RegDst_ctrl_o 		: OUT 	STD_LOGIC;
		ALUSrc_ctrl_o 		: OUT 	STD_LOGIC;
		MemtoReg_ctrl_o 	: OUT 	STD_LOGIC;
		RegWrite_ctrl_o 	: OUT 	STD_LOGIC;
		MemRead_ctrl_o 		: OUT 	STD_LOGIC;
		MemWrite_ctrl_o	 	: OUT 	STD_LOGIC;
		Branch_ctrl_o 		: OUT 	STD_LOGIC;
		Jal_ctrl_o 				: OUT 	STD_LOGIC;
		Jalr_ctrl_o 			: OUT 	STD_LOGIC;
		UpperIm_ctrl_o		: OUT 	STD_LOGIC_VECTOR(1 DOWNTO 0);
		ALUOp_ctrl_o	 		: OUT 	STD_LOGIC_VECTOR(4 DOWNTO 0)
	);
	end component;
---------------------------------------------------------
	component dmemory is
		generic(
			DATA_BUS_WIDTH 	: integer := 32;
			DTCM_ADDR_WIDTH : integer := 8;
			WORDS_NUM 			: integer := 256
		);
		PORT(
			--Inputs
			clk_i						: IN 	STD_LOGIC;
			rst_i						: IN 	STD_LOGIC;
			dtcm_addr_i 		: IN 	STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
			dtcm_data_wr_i 	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			MemRead_ctrl_i  : IN 	STD_LOGIC;
			MemWrite_ctrl_i : IN 	STD_LOGIC;

			--Outputs
			dtcm_data_rd_o 	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	component Execute is
		generic(
			DATA_BUS_WIDTH 	: integer := 32;
			PC_WIDTH 				: integer := 10
		);
		PORT(
			--Inputs
			read_data1_i 		: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			read_data2_i 		: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			sign_extend_i 	: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			UpperIm_ctrl_i	: IN 	STD_LOGIC_VECTOR(1 DOWNTO 0);
			ALUOp_ctrl_i	 	: IN 	STD_LOGIC_VECTOR(4 DOWNTO 0);
			ALUSrc_ctrl_i 	: IN 	STD_LOGIC;
			pc_i						: IN 	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			exmem_fwd_i			: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			memwb_fwd_i			: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			fwd_a_i					: IN 	STD_LOGIC_VECTOR(1 DOWNTO 0);
			fwd_b_i					: IN 	STD_LOGIC_VECTOR(1 DOWNTO 0);

			--Outputs
			brTaken_o 			: OUT	STD_LOGIC;
			alu_res_o 			: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			addr_gen_o 			: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			fwd_rs1_o				: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			fwd_rs2_o				: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	component Idecode is
		generic(
			PC_WIDTH 				: integer	:= 10;
			DATA_BUS_WIDTH	: integer := 32
		);
		PORT(
			--Inputs
			clk_i						: IN 	STD_LOGIC;
			rst_i						: IN 	STD_LOGIC;
			instruction_i 	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			wb_write_data_i	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			wb_regwrite_i		: IN 	STD_LOGIC;
			wb_rd_i					: IN 	STD_LOGIC_VECTOR(4 DOWNTO 0);

			--Outputs
			read_data1_o		: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			read_data2_o		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			SignExt_o 			: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	component Ifetch is
		generic(
			WORD_GRANULARITY 	: boolean	:= False;
			DATA_BUS_WIDTH 		: integer	:= 32;
			PC_WIDTH 					: integer	:= 10;
			ITCM_ADDR_WIDTH 	: integer	:= 8;
			WORDS_NUM 				: integer	:= 256
		);
		PORT(
			--Inputs
			clk_i					: IN 	STD_LOGIC;
			rst_i 				: IN 	STD_LOGIC;
			PCwrite_i			: IN 	STD_LOGIC;
			IFIDwrite_i		: IN 	STD_LOGIC;
			flush_i				: IN 	STD_LOGIC;
			branch_target_i	: IN 	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);

			--Outputs
			pc_o 					: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			pc_plus4_o 		: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			instruction_o : OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	component reg_id_ex is
		generic( DATA_BUS_WIDTH : integer := 32; PC_WIDTH : integer := 13 );
		PORT(
			clk_i, rst_i, flush_i : IN STD_LOGIC;
			rd1_i, rd2_i, imm_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			pc_i, pc4_i : IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			rs1_i, rs2_i, rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			aluop_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			alusrc_i : IN STD_LOGIC;
			upperim_i : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			memread_i, memwrite_i, branch_i, jal_i, jalr_i : IN STD_LOGIC;
			regwrite_i, memtoreg_i, link_i, is_mul_i : IN STD_LOGIC;
			rd1_o, rd2_o, imm_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			pc_o, pc4_o : OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			rs1_o, rs2_o, rd_o : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
			aluop_o : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
			alusrc_o : OUT STD_LOGIC;
			upperim_o : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
			memread_o, memwrite_o, branch_o, jal_o, jalr_o : OUT STD_LOGIC;
			regwrite_o, memtoreg_o, link_o, is_mul_o : OUT STD_LOGIC
		);
	end component;
---------------------------------------------------------
	component reg_ex_mem is
		generic( DATA_BUS_WIDTH : integer := 32; PC_WIDTH : integer := 13 );
		PORT(
			clk_i, rst_i, flush_i : IN STD_LOGIC;
			alu_res_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			brtaken_i : IN STD_LOGIC;
			addr_gen_i : IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			store_data_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			pc_i, pc4_i : IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			p0_i, m_i, p3_i : IN STD_LOGIC_VECTOR(17 DOWNTO 0);
			memread_i, memwrite_i, branch_i, jal_i, jalr_i : IN STD_LOGIC;
			regwrite_i, memtoreg_i, link_i, is_mul_i : IN STD_LOGIC;
			alu_res_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			brtaken_o : OUT STD_LOGIC;
			addr_gen_o : OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			store_data_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			rd_o : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
			pc_o, pc4_o : OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			p0_o, m_o, p3_o : OUT STD_LOGIC_VECTOR(17 DOWNTO 0);
			memread_o, memwrite_o, branch_o, jal_o, jalr_o : OUT STD_LOGIC;
			regwrite_o, memtoreg_o, link_o, is_mul_o : OUT STD_LOGIC
		);
	end component;
---------------------------------------------------------
	component reg_mem_wb is
		generic( DATA_BUS_WIDTH : integer := 32; PC_WIDTH : integer := 13 );
		PORT(
			clk_i, rst_i : IN STD_LOGIC;
			alu_res_i, mul_res_i, dtcm_data_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			pc4_i : IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			regwrite_i, memtoreg_i, link_i, is_mul_i : IN STD_LOGIC;
			alu_res_o, mul_res_o, dtcm_data_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			rd_o : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
			pc4_o : OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			regwrite_o, memtoreg_o, link_o, is_mul_o : OUT STD_LOGIC
		);
	end component;
---------------------------------------------------------
	component forwarding_unit is
		PORT(
			idex_rs1_i, idex_rs2_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			exmem_rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			exmem_regwrite_i, exmem_is_alu_i : IN STD_LOGIC;
			memwb_rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			memwb_regwrite_i : IN STD_LOGIC;
			fwd_a_o, fwd_b_o : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	component stall_unit is
		PORT(
			ifid_rs1_i, ifid_rs2_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			idex_rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			idex_memread_i, idex_is_mul_i : IN STD_LOGIC;
			exmem_rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			memwb_rd_i : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			pcwrite_o, ifidwrite_o, stall_o : OUT STD_LOGIC
		);
	end component;
---------------------------------------------------------
	component mult_stage1 is
		generic( DATA_BUS_WIDTH : integer := 32 );
		PORT(
			a_i, b_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			P0_o, M_o, P3_o : OUT STD_LOGIC_VECTOR(17 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	component mult_stage2 is
		generic( DATA_BUS_WIDTH : integer := 32 );
		PORT(
			P0_i, M_i, P3_i : IN STD_LOGIC_VECTOR(17 DOWNTO 0);
			mul_res_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------
	COMPONENT PLL IS
		port(
			areset		: IN STD_LOGIC  := '0';
			inclk0		: IN STD_LOGIC  := '0';
			c0     		: OUT STD_LOGIC ;
			locked		: OUT STD_LOGIC
		);
  END COMPONENT;
---------------------------------------------------------

end aux_package;
