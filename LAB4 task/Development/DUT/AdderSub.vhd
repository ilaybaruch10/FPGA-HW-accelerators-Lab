LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

ENTITY AdderSub IS
	GENERIC (n : INTEGER := 8);
	PORT (
		Y_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0); 
		X_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		ALUFN_i : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		res_o   : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		cout_o  : OUT STD_LOGIC
	);
END AdderSub;
--------------------------------------------------------
ARCHITECTURE struct OF AdderSub IS
	-- Carry chain: carry(0)=cin, carry(n)=cout
	SIGNAL carry        : STD_LOGIC_VECTOR(n DOWNTO 0);
	SIGNAL sub_cont     : STD_LOGIC;
	SIGNAL Y_mux        : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL X_mux        : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL X_xor        : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL adder_result : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL two_vec      : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
BEGIN
	two_vec <= (1 => '1', OTHERS => '0');

	-- sub_cont='1' for subtract-type ops: Y-X(001), neg(X)(010), Y-2(100)
	sub_cont <= '1' WHEN (ALUFN_i = "001" OR ALUFN_i = "010" OR ALUFN_i = "100")
	            ELSE '0';

	-- Y mux: force Y to 0 for neg(X) so that result = 0 - X
	Y_mux <= (OTHERS => '0') WHEN ALUFN_i = "010" ELSE Y_i;

	X_mux <= two_vec WHEN (ALUFN_i = "011" OR ALUFN_i = "100") ELSE X_i;

	xor_gen: FOR i IN 0 TO n-1 GENERATE
		X_xor(i) <= X_mux(i) XOR sub_cont;
	END GENERATE xor_gen;

	-- Carry-in = sub_cont: '1' completes the 2's complement negation
	carry(0) <= sub_cont;

	-- Ripple carry chain: n Full Adder instances (FA from aux_package)
	fa_gen: FOR i IN 0 TO n-1 GENERATE
		FAi: FA PORT MAP (
			xi   => Y_mux(i),
			yi   => X_xor(i),
			cin  => carry(i),
			s    => adder_result(i),
			cout => carry(i+1)
		);
	END GENERATE fa_gen;

	-- Force output to 0 for undefined ALUFN values (per spec)
	res_o <= adder_result WHEN (ALUFN_i = "000" OR ALUFN_i = "001" OR ALUFN_i = "010" OR ALUFN_i = "011" OR ALUFN_i = "100")
			 ELSE (Y_i(n/2 - 1 DOWNTO 0 ) & Y_i(n-1 DOWNTO n/2)) WHEN ALUFN_i = "101"
	         ELSE (OTHERS => '0');
	cout_o <= carry(n);
END struct;