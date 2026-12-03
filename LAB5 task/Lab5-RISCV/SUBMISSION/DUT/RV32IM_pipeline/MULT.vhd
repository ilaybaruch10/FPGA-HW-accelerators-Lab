--============================================================================
-- Copyright 2026 Hananya Ribo
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- Two-stage 16-bit multiplier for the pipelined RV32IM core.
--   mul rd, rs1, rs2 :  rd = rs1[15:0] * rs2[15:0]   (32-bit result)
-- The 16x16 product is built from four embedded 8-bit multipliers (Fig.6):
--   Stage 1 (EX) : P0=A_lo*B_lo, P1=A_lo*B_hi, P2=A_hi*B_lo, P3=A_hi*B_hi, M=P1+P2
--   Stage 2 (MEM): RESULT = P0 + (M<<8) + (P3<<16)
-- The {P0,M,P3} partials are registered across the EX/MEM pipeline boundary.
--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_SIGNED.ALL;

--============================================================================
-- Multiplier Stage 1 (lives in the EX stage) : partial products
--============================================================================
ENTITY mult_stage1 IS
	generic(
		DATA_BUS_WIDTH : integer := 32
	);
	PORT(
		--Inputs : the (forwarded) ALU operands
		a_i		: IN	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		b_i		: IN	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

		--Outputs : partial products to be registered into EX/MEM
		P0_o	: OUT	STD_LOGIC_VECTOR(17 DOWNTO 0);
		M_o		: OUT	STD_LOGIC_VECTOR(17 DOWNTO 0);
		P3_o	: OUT	STD_LOGIC_VECTOR(17 DOWNTO 0)
	);
END mult_stage1;

ARCHITECTURE comb OF mult_stage1 IS
	SIGNAL P0 : STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL P1 : STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL P2 : STD_LOGIC_VECTOR(17 DOWNTO 0);
	SIGNAL P3 : STD_LOGIC_VECTOR(17 DOWNTO 0);
BEGIN
	-- four 8-bit (9x9 with sign-bit padding) embedded multipliers
	P0 <= ('0' & a_i(7  DOWNTO 0)) * ('0' & b_i(7  DOWNTO 0));
	P1 <= ('0' & a_i(7  DOWNTO 0)) * ('0' & b_i(15 DOWNTO 8));
	P2 <= ('0' & a_i(15 DOWNTO 8)) * ('0' & b_i(7  DOWNTO 0));
	P3 <= ('0' & a_i(15 DOWNTO 8)) * ('0' & b_i(15 DOWNTO 8));

	P0_o <= P0;
	M_o  <= P1 + P2;
	P3_o <= P3;
END comb;

--============================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_SIGNED.ALL;

--============================================================================
-- Multiplier Stage 2 (lives in the MEM stage) : final assembly
--============================================================================
ENTITY mult_stage2 IS
	generic(
		DATA_BUS_WIDTH : integer := 32
	);
	PORT(
		--Inputs : partial products registered in EX/MEM
		P0_i	: IN	STD_LOGIC_VECTOR(17 DOWNTO 0);
		M_i		: IN	STD_LOGIC_VECTOR(17 DOWNTO 0);
		P3_i	: IN	STD_LOGIC_VECTOR(17 DOWNTO 0);

		--Output : 32-bit product
		mul_res_o : OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
	);
END mult_stage2;

ARCHITECTURE comb OF mult_stage2 IS
BEGIN
	-- RESULT = P0 + (M << 8) + (P3 << 16)
	mul_res_o <= ((13 DOWNTO 0 => '0') & P0_i)
	           + ((5  DOWNTO 0 => '0') & M_i & x"00")
	           + (P3_i(15 DOWNTO 0) & x"0000");
END comb;
