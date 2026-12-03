--============================================================================
-- Copyright 2026 Hananya Ribo
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- IFETCH module (IF stage) for the PIPELINED RV32IM core.
--   Provides the PC and the ITCM. The synchronous-ITCM address register is the
--   twin of the PC register, so the aligned {pc_o, instruction_o} output IS the
--   IF/ID pipeline boundary (no separate IF/ID register is needed).
--   * PCwrite_i  : '0' freezes the PC (load/mul-use interlock).
--   * flush_i    : redirect to branch_target_i (branch/jump resolved in MEM).
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
LIBRARY altera_mf;
USE altera_mf.altera_mf_components.all;


ENTITY Ifetch IS
	generic(
		WORD_GRANULARITY 	: boolean	:= False;
		DATA_BUS_WIDTH 		: integer	:= 32;
		PC_WIDTH 					: integer	:= 10;
		ITCM_ADDR_WIDTH 	: integer	:= 8;
		WORDS_NUM 				: integer	:= 256
	);
	PORT(
		--Inputs
		clk_i						: IN 	STD_LOGIC;
		rst_i 					: IN 	STD_LOGIC;
		PCwrite_i				: IN 	STD_LOGIC;										-- '0' => hold PC (stall)
		IFIDwrite_i			: IN 	STD_LOGIC;										-- '0' => hold the IF/ID boundary (stall)
		flush_i					: IN 	STD_LOGIC;										-- '1' => redirect (branch/jump taken)
		branch_target_i	: IN 	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);	-- resolved target (from MEM)

		--Outputs
		pc_o 						: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc_plus4_o 			: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		instruction_o 	: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
	);
END Ifetch;


ARCHITECTURE behavior OF Ifetch IS
	SIGNAL pc_q						: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL itcm_addr_w		: STD_LOGIC_VECTOR(ITCM_ADDR_WIDTH-1 DOWNTO 0);
	SIGNAL ifid_addr_w		: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL next_pc_w  		: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL rst_q  				: STD_LOGIC;

BEGIN
	--=======================================
	-- ITCM (ROM) connection
	--=======================================
	inst_memory: altsyncram
	GENERIC MAP (
		operation_mode					=> "ROM",
		width_a 								=> DATA_BUS_WIDTH,
		widthad_a 							=> ITCM_ADDR_WIDTH,
		numwords_a 							=> WORDS_NUM,
		lpm_hint 								=> "ENABLE_RUNTIME_MOD = YES,INSTANCE_NAME = ITCM",
		lpm_type 								=> "altsyncram",
		outdata_reg_a 					=> "UNREGISTERED",
		init_file 							=> "C:\Users\omer2\VHDL\Lab5-RISCV\Lab5-VHDL_PIPELINED\Benchmark_App\test1\RV32IM\man_compiled\bin\M9K-intel\ITCM.hex",
		intended_device_family	=> "Cyclone"
	)
	PORT MAP (
		clock0    => clk_i,
		address_a	=> itcm_addr_w,
		q_a 	   	=> instruction_o
	);
-------------------------------------------------------------------------------------
-- rst_i synchronization
-------------------------------------------------------------------------------------
PROCESS (clk_i, rst_i)
	BEGIN
		IF rst_i = '1' THEN
			rst_q <= '1';	-- preset
		ELSIF(clk_i'EVENT  AND clk_i='1') THEN
			rst_q <= rst_i;
		END IF;
END PROCESS;

-----------------------------------------------------------------------------------
-- Next-PC selection (priority: reset > branch/jump flush > stall-hold > seq)
--   flush     -> branch_target_i (resolved in MEM stage 4)
--   not write  -> hold pc_q (re-fetch the held instruction)
--   otherwise -> pc_q + 4
-----------------------------------------------------------------------------------
	next_pc_w	<=	(others => '0') 					WHEN	rst_q = '1'			ELSE
								branch_target_i						WHEN	flush_i = '1'		ELSE
								pc_q											WHEN	PCwrite_i = '0'	ELSE	-- stall hold
								pc_q + 4;																					-- sequential
-----------------------------------------------------------------------------------
-- pc register (the stall-hold is encoded in next_pc_w, so no enable needed)
-------------------------------------------------------------------------------------
PROCESS (clk_i, rst_i)
	BEGIN
		IF rst_i = '1' THEN
			pc_q <= (OTHERS => '0') ;
		ELSIF(clk_i'EVENT  AND clk_i='1') THEN
			pc_q <= next_pc_w;
		END IF;
END PROCESS;
-----------------------------------------------------------------------------------
	-- IF/ID boundary enable (Fig.7 IF/ID 'ena'): the synchronous ITCM output
	-- register IS the IF/ID register, so holding its address input holds the
	-- IF/ID contents (the same instruction is re-fetched) during a stall.
	ifid_addr_w <= next_pc_w WHEN IFIDwrite_i = '1' ELSE pc_q;

	-- send address to inst. memory address register
	G1:
	if (WORD_GRANULARITY = True) generate 			-- i.e. each WORD has unike address
		itcm_addr_w <= ifid_addr_w(PC_WIDTH-1 DOWNTO 2);
	elsif (WORD_GRANULARITY = False) generate 	-- i.e. each BYTE has unike address
		itcm_addr_w <= ifid_addr_w;
	end generate;
---------------------------------------------------------------------------------------
	pc_o 				<= 	pc_q;
	pc_plus4_o	<= 	pc_q + 4;
---------------------------------------------------------------------------------------

END behavior;
