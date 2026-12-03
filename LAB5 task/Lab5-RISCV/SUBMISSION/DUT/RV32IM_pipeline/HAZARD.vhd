--============================================================================
-- Copyright 2026 Hananya Ribo
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- Data-hazard handling for the pipelined RV32IM core (Fig.7):
--   * forwarding_unit : full forwarding from EX/MEM and MEM/WB into EX
--   * stall_unit      : combinational interlock for the load/mul-use hazard
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

--============================================================================
-- Forwarding Unit (combinational)
--   Forward select encoding for the EX-stage Ain/Bin muxes:
--     "00" -> use the ID/EX register operand (no forward)
--     "01" -> forward EX/MEM ALU result
--     "10" -> forward MEM/WB write-back value
--   EX/MEM has priority over MEM/WB. The EX/MEM path is only taken when that
--   instruction's write-back source is the ALU result (is_alu='1'); for a load
--   or a mul the value is not ready in EX/MEM, so only the MEM/WB path is used
--   (the interlock guarantees the consumer is far enough behind).
--============================================================================
ENTITY forwarding_unit IS
	PORT(
		--Inputs
		idex_rs1_i			: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		idex_rs2_i			: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		exmem_rd_i			: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		exmem_regwrite_i	: IN	STD_LOGIC;
		exmem_is_alu_i		: IN	STD_LOGIC;
		memwb_rd_i			: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		memwb_regwrite_i	: IN	STD_LOGIC;

		--Outputs
		fwd_a_o				: OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
		fwd_b_o				: OUT	STD_LOGIC_VECTOR(1 DOWNTO 0)
	);
END forwarding_unit;

ARCHITECTURE comb OF forwarding_unit IS
	CONSTANT ZERO5 : STD_LOGIC_VECTOR(4 DOWNTO 0) := "00000";

	FUNCTION fwd_sel( rs			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	                  exmem_rd		: STD_LOGIC_VECTOR(4 DOWNTO 0);
	                  exmem_rw		: STD_LOGIC;
	                  exmem_alu		: STD_LOGIC;
	                  memwb_rd		: STD_LOGIC_VECTOR(4 DOWNTO 0);
	                  memwb_rw		: STD_LOGIC) RETURN STD_LOGIC_VECTOR IS
	BEGIN
		IF (exmem_rw = '1' AND exmem_alu = '1' AND exmem_rd /= ZERO5 AND exmem_rd = rs) THEN
			RETURN "01";											-- forward EX/MEM
		ELSIF (memwb_rw = '1' AND memwb_rd /= ZERO5 AND memwb_rd = rs) THEN
			RETURN "10";											-- forward MEM/WB
		ELSE
			RETURN "00";											-- no forward
		END IF;
	END FUNCTION;
BEGIN
	fwd_a_o <= fwd_sel(idex_rs1_i, exmem_rd_i, exmem_regwrite_i, exmem_is_alu_i,
	                   memwb_rd_i, memwb_regwrite_i);
	fwd_b_o <= fwd_sel(idex_rs2_i, exmem_rd_i, exmem_regwrite_i, exmem_is_alu_i,
	                   memwb_rd_i, memwb_regwrite_i);
END comb;

--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

--============================================================================
-- Stall Condition Unit (combinational interlock)
--   The only hazard that full forwarding cannot cover is load/mul-use: the
--   value of a load (MemRead) or a 2-stage mul is not ready until end of MEM,
--   but the dependent instruction would need it in EX one cycle too early.
--   When detected: freeze PC and IF/ID, and inject a bubble into ID/EX.
--============================================================================
ENTITY stall_unit IS
	PORT(
		--Inputs : consumer in ID vs. the three in-flight destinations (Fig.7)
		ifid_rs1_i		: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		ifid_rs2_i		: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		idex_rd_i		: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);
		idex_memread_i	: IN	STD_LOGIC;
		idex_is_mul_i	: IN	STD_LOGIC;
		exmem_rd_i		: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);	-- EX/MEMrd (Fig.7)
		memwb_rd_i		: IN	STD_LOGIC_VECTOR(4 DOWNTO 0);	-- MEM/WBrd (Fig.7)

		--Outputs
		pcwrite_o		: OUT	STD_LOGIC;	-- '0' => hold PC
		ifidwrite_o		: OUT	STD_LOGIC;	-- '0' => hold IF/ID
		stall_o			: OUT	STD_LOGIC	-- '1' => bubble into ID/EX
	);
END stall_unit;

ARCHITECTURE comb OF stall_unit IS
	CONSTANT ZERO5			: STD_LOGIC_VECTOR(4 DOWNTO 0) := "00000";
	SIGNAL   match_idex		: STD_LOGIC;
	SIGNAL   match_exmem	: STD_LOGIC;
	SIGNAL   match_memwb	: STD_LOGIC;
	SIGNAL   hazard			: STD_LOGIC;
BEGIN
	--------------------------------------------------------------------------
	-- Combinational check of the consumer in ID against each in-flight
	-- destination register (ID/EXrd, EX/MEMrd, MEM/WBrd) as drawn in Fig.7.
	--------------------------------------------------------------------------
	match_idex  <= '1' WHEN (idex_rd_i  /= ZERO5 AND (idex_rd_i  = ifid_rs1_i OR idex_rd_i  = ifid_rs2_i)) ELSE '0';
	match_exmem <= '1' WHEN (exmem_rd_i /= ZERO5 AND (exmem_rd_i = ifid_rs1_i OR exmem_rd_i = ifid_rs2_i)) ELSE '0';
	match_memwb <= '1' WHEN (memwb_rd_i /= ZERO5 AND (memwb_rd_i = ifid_rs1_i OR memwb_rd_i = ifid_rs2_i)) ELSE '0';

	--------------------------------------------------------------------------
	-- Only the ID/EX producer can be "not ready": a load (MemRead) or the
	-- 2-stage mul produces its value at the end of MEM, one cycle too late for
	-- a consumer entering EX.  A producer already in EX/MEM or MEM/WB is always
	-- resolvable by the forwarding unit (or by the not(clk) RF write), so those
	-- two matches contribute no stall - they are checked but never stall.
	--------------------------------------------------------------------------
	hazard <= match_idex AND (idex_memread_i OR idex_is_mul_i);

	stall_o		<= hazard;
	pcwrite_o	<= NOT hazard;
	ifidwrite_o	<= NOT hazard;
END comb;
