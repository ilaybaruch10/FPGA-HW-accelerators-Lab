-- alu_timing.vhd
-- Timing-analysis fixture for the COMBINATIONAL subpart (LAB4 "Performance
-- Test Case", Figure 1).
--
-- The pure-combinational ALU is confined between an input register and an
-- output register clocked by the same clock:
--
--        Inputs --[in_reg]--> ALU --[out_reg]--> Outputs
--
-- This lets Quartus TimeQuest report the ALU's own fmax and critical path
-- (a pure combinational block has no registers of its own, so it cannot be
-- timed directly).
--
-- IMPORTANT: this entity is used ONLY for the combinational-subpart timing
-- measurement in Quartus. It is NOT instantiated by system_top and is not part
-- of the functional datapath. Set it as the Quartus top-level only for that
-- specific timing run.

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

ENTITY alu_timing IS
	GENERIC (n : INTEGER := 8; k : INTEGER := 3; m : INTEGER := 4);
	PORT (
		clk_i, rst_i : IN  STD_LOGIC;
		Y_i, X_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		ALUFN_i      : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
		ALUout_o     : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC
	);
END alu_timing;

ARCHITECTURE rtl OF alu_timing IS
	-- Registered inputs (input DFF stage)
	SIGNAL Y_q, X_q       : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL ALUFN_q        : STD_LOGIC_VECTOR(4 DOWNTO 0);
	-- Combinational ALU result (the net under timing test)
	SIGNAL alu_res        : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Nf, Cf, Zf, Vf : STD_LOGIC;
BEGIN

	-- Input register stage
	in_reg : PROCESS (clk_i)
	BEGIN
		IF rising_edge(clk_i) THEN
			IF rst_i = '1' THEN
				Y_q     <= (OTHERS => '0');
				X_q     <= (OTHERS => '0');
				ALUFN_q <= (OTHERS => '0');
			ELSE
				Y_q     <= Y_i;
				X_q     <= X_i;
				ALUFN_q <= ALUFN_i;
			END IF;
		END IF;
	END PROCESS;

	-- Combinational ALU under test (operates on registered inputs)
	u_alu : alu
		GENERIC MAP (n => n, k => k, m => m)
		PORT MAP (
			Y_i      => Y_q,
			X_i      => X_q,
			ALUFN_i  => ALUFN_q,
			ALUout_o => alu_res,
			Nflag_o  => Nf,
			Cflag_o  => Cf,
			Zflag_o  => Zf,
			Vflag_o  => Vf
		);

	-- Output register stage
	out_reg : PROCESS (clk_i)
	BEGIN
		IF rising_edge(clk_i) THEN
			IF rst_i = '1' THEN
				ALUout_o <= (OTHERS => '0');
				Nflag_o  <= '0';
				Cflag_o  <= '0';
				Zflag_o  <= '0';
				Vflag_o  <= '0';
			ELSE
				ALUout_o <= alu_res;
				Nflag_o  <= Nf;
				Cflag_o  <= Cf;
				Zflag_o  <= Zf;
				Vflag_o  <= Vf;
			END IF;
		END IF;
	END PROCESS;

END rtl;
