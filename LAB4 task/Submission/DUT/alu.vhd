-- alu.vhd
-- Combinational subpart of the LAB4 digital system.
-- This is the LAB1 ALU top, renamed to `alu` so the LAB4 `system_top`
-- can stay purely structural. Functionality is unchanged.

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------
ENTITY alu IS
	GENERIC (n : INTEGER := 8;
	         k : integer := 3;   -- k = log2(n)
	         m : integer := 4);  -- m = 2^(k-1)
	PORT (
		Y_i, X_i : IN  STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		ALUFN_i  : IN  STD_LOGIC_VECTOR (4 DOWNTO 0);
		ALUout_o : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC
	);
END alu;
-------------------------------------
ARCHITECTURE struct OF alu IS

	-- Internal interconnect
	SIGNAL Adder_res, Shifter_res, Logic_res : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL final_result                      : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Y_adder,   X_adder                : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Y_logic,   X_logic                : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Y_shifter, X_shifter              : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL carry_out_int, shifter_cout       : STD_LOGIC;
	SIGNAL v_a_msb, v_b_msb, v_sub           : STD_LOGIC;

BEGIN
	-- Input AND-gate stage: pass operands only to the active unit
	Y_adder   <= Y_i WHEN ALUFN_i(4 DOWNTO 3) = "01" ELSE (OTHERS => '0');
	X_adder   <= X_i WHEN ALUFN_i(4 DOWNTO 3) = "01" ELSE (OTHERS => '0');
	Y_logic   <= Y_i WHEN ALUFN_i(4 DOWNTO 3) = "11" ELSE (OTHERS => '0');
	X_logic   <= X_i WHEN ALUFN_i(4 DOWNTO 3) = "11" ELSE (OTHERS => '0');
	Y_shifter <= Y_i WHEN ALUFN_i(4 DOWNTO 3) = "10" ELSE (OTHERS => '0');
	X_shifter <= X_i WHEN ALUFN_i(4 DOWNTO 3) = "10" ELSE (OTHERS => '0');

	U_AdderSub : AdderSub
		GENERIC MAP (n => n)
		PORT MAP (Y_i => Y_adder, X_i => X_adder,
		          ALUFN_i => ALUFN_i(2 DOWNTO 0),
		          res_o => Adder_res, cout_o => carry_out_int);

	U_Shifter : Shifter
		GENERIC MAP (n => n, k => k)
		PORT MAP (Y_i => Y_shifter, X_i => X_shifter,
		          ALUFN_i => ALUFN_i(2 DOWNTO 0),
		          res_o => Shifter_res, Cout_o => shifter_cout);

	U_Logic : Logic
		GENERIC MAP (n => n)
		PORT MAP (Y_i => Y_logic, X_i => X_logic,
		          ALUFN_i => ALUFN_i(2 DOWNTO 0),
		          res_o => Logic_res);

	-- Output mux
	final_result <= Adder_res   WHEN ALUFN_i(4 DOWNTO 3) = "01" ELSE
	                Shifter_res WHEN ALUFN_i(4 DOWNTO 3) = "10" ELSE
	                Logic_res   WHEN ALUFN_i(4 DOWNTO 3) = "11" ELSE
	                (OTHERS => '0');
	ALUout_o <= final_result;

	-- Flags
	Nflag_o <= final_result(n-1);

	Cflag_o <= carry_out_int
	             WHEN (ALUFN_i(4 DOWNTO 3) = "01" AND
	                   (ALUFN_i(2 DOWNTO 0) = "000" OR ALUFN_i(2 DOWNTO 0) = "001" OR
	                    ALUFN_i(2 DOWNTO 0) = "010" OR ALUFN_i(2 DOWNTO 0) = "011" OR
	                    ALUFN_i(2 DOWNTO 0) = "100"))
	           ELSE shifter_cout
	             WHEN (ALUFN_i(4 DOWNTO 3) = "10" AND
	                   (ALUFN_i(2 DOWNTO 0) = "000" OR ALUFN_i(2 DOWNTO 0) = "001"))
	           ELSE '0';

	Zflag_o <= '1' WHEN final_result = (final_result'RANGE => '0') ELSE '0';

	-- Overflow flag: signed overflow detection for add/sub
	v_sub   <= '1' WHEN (ALUFN_i(2 DOWNTO 0) = "001" OR ALUFN_i(2 DOWNTO 0) = "010" OR
	                     ALUFN_i(2 DOWNTO 0) = "100") ELSE '0';
	v_a_msb <= '0' WHEN ALUFN_i(2 DOWNTO 0) = "010" ELSE Y_i(n-1);
	v_b_msb <= v_sub WHEN (ALUFN_i(2 DOWNTO 0) = "011" OR ALUFN_i(2 DOWNTO 0) = "100")
	          ELSE (X_i(n-1) XOR v_sub);
	Vflag_o <= (v_a_msb XOR Adder_res(n-1)) AND (v_b_msb XOR Adder_res(n-1))
	             WHEN (ALUFN_i(4 DOWNTO 3) = "01" AND
	                   (ALUFN_i(2 DOWNTO 0) = "000" OR ALUFN_i(2 DOWNTO 0) = "001" OR
	                    ALUFN_i(2 DOWNTO 0) = "010" OR ALUFN_i(2 DOWNTO 0) = "011" OR
	                    ALUFN_i(2 DOWNTO 0) = "100"))
	           ELSE '0';

END struct;
