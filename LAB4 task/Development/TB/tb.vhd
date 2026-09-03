-- tb.vhd
-- Testbench for the LAB4 digital_system (the overall DUT, Figure 3).
--
-- Style follows the course reference TB (tb_ref1.vhd): a deterministic
-- in-source "instruction cache" (ALUFN_prog) is walked one opcode per step,
-- with matching operands in Y_prog / X_prog. No external files, no randomness.
--
-- Two phases:
--   Phase A : every ALU opcode of Figure 6 (Arithmetic, Shift, Boolean).
--             ena is high, but the PWM is auto-gated off (ALUFN[4:3] /= "00").
--   Phase B : the three PWM modes, with a fixed period (Y) and duty (X).
--
-- The whole run is ~8 us, so a single "run 8 us" shows everything.

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------------------------------------------------
ENTITY tb IS
	CONSTANT n        : INTEGER := 8;
	CONSTANT k        : INTEGER := 3;   -- k = log2(n)
	CONSTANT m        : INTEGER := 4;   -- m = 2^(k-1)
	CONSTANT ALU_ROWS : INTEGER := 13;  -- (number of ALU instructions) - 1
END tb;
-------------------------------------------------------------------------------
ARCHITECTURE rtb OF tb IS
	TYPE op_mem  IS ARRAY (0 TO ALU_ROWS) OF STD_LOGIC_VECTOR(4 DOWNTO 0);
	TYPE dat_mem IS ARRAY (0 TO ALU_ROWS) OF STD_LOGIC_VECTOR(15 DOWNTO 0);

	-- "Instruction cache": one ALU opcode per row (Figure 6 ISA)
	CONSTANT ALUFN_prog : op_mem := (
		"01000", "01001", "01010", "01011", "01100",          -- Y+X, Y-X, neg(X), Y+2, Y-2
		"10000", "10001",                                     -- SHL, SHR
		"11000", "11001", "11010", "11011", "11100", "11101", "11110"); -- not,or,and,xor,nor,nand,xnor

	-- Matching operands (the 8-bit ALU uses the low byte)
	CONSTANT Y_prog : dat_mem := (
		x"0005", x"0005", x"0000", x"0005", x"0005",
		x"0081", x"0081",
		x"00AA", x"00AA", x"00AA", x"00AA", x"00AA", x"00AA", x"00AA");
	CONSTANT X_prog : dat_mem := (
		x"0003", x"0003", x"0007", x"0000", x"0000",
		x"0002", x"0002",
		x"0055", x"0055", x"0055", x"000F", x"0055", x"0055", x"000F");

	CONSTANT CLK_PERIOD : TIME := 20 ns;  -- 50 MHz-style sim clock

	SIGNAL clk, rst, ena : STD_LOGIC := '0';
	SIGNAL Y, X          : STD_LOGIC_VECTOR(15 DOWNTO 0) := (OTHERS => '0');
	SIGNAL ALUFN         : STD_LOGIC_VECTOR(4 DOWNTO 0)  := (OTHERS => '0');
	SIGNAL ALUout        : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Nflag, Cflag, Zflag, Vflag, PWMout : STD_LOGIC;
BEGIN
	-- DUT
	dut : digital_system
		GENERIC MAP (n, k, m)
		PORT MAP (clk, rst, ena, Y, X, ALUFN,
		          ALUout, Nflag, Cflag, Zflag, Vflag, PWMout);

	-- Free-running clock
	clk_proc : PROCESS
	BEGIN
		clk <= '0'; WAIT FOR CLK_PERIOD/2;
		clk <= '1'; WAIT FOR CLK_PERIOD/2;
	END PROCESS;

	-- Stimulus
	stim : PROCESS
	BEGIN
		---------------------------------------------------------------
		-- Reset
		---------------------------------------------------------------
		rst <= '1'; ena <= '0';
		WAIT FOR 4*CLK_PERIOD;
		rst <= '0';
		WAIT FOR 2*CLK_PERIOD;

		---------------------------------------------------------------
		-- Phase A: ALU instruction sweep (combinational)
		-- ena='1', but PWM is auto-gated off because ALUFN[4:3] /= "00".
		---------------------------------------------------------------
		ena <= '1';
		FOR i IN 0 TO ALU_ROWS LOOP
			ALUFN <= ALUFN_prog(i);
			Y     <= Y_prog(i);
			X     <= X_prog(i);
			WAIT FOR 5*CLK_PERIOD;          -- 100 ns per instruction
		END LOOP;

		---------------------------------------------------------------
		-- Phase B: PWM demonstration (ALUFN[4:3]="00")
		-- period Y = 16 counts, duty threshold X = 6 counts.
		---------------------------------------------------------------
		Y <= x"0010";                       -- period
		X <= x"0006";                       -- duty threshold
		rst <= '1'; WAIT FOR 2*CLK_PERIOD;  -- restart the timer
		rst <= '0';

		ALUFN <= "00000"; WAIT FOR 100*CLK_PERIOD;   -- Mode 0: Set/Reset
		ALUFN <= "00001"; WAIT FOR 100*CLK_PERIOD;   -- Mode 1: Reset/Set
		ALUFN <= "00010"; WAIT FOR 100*CLK_PERIOD;   -- Mode 2: Toggle

		ena <= '0';
		WAIT FOR 10*CLK_PERIOD;
		ASSERT FALSE REPORT "Simulation finished OK" SEVERITY NOTE;
		WAIT;
	END PROCESS;

END architecture rtb;
