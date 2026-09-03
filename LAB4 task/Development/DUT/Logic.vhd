LIBRARY ieee;
USE ieee.std_logic_1164.all;


ENTITY Logic IS
	GENERIC (n : INTEGER := 8);
	PORT (
		Y_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		X_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		ALUFN_i : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		res_o   : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0)
	);
END Logic;
--------------------------------------------------------
ARCHITECTURE dataflow OF Logic IS
BEGIN
	res_o <= NOT Y_i           WHEN ALUFN_i = "000" ELSE
	         Y_i OR  X_i       WHEN ALUFN_i = "001" ELSE
	         Y_i AND X_i       WHEN ALUFN_i = "010" ELSE
	         Y_i XOR X_i       WHEN ALUFN_i = "011" ELSE
	         NOT (Y_i OR  X_i) WHEN ALUFN_i = "100" ELSE
	         NOT (Y_i AND X_i) WHEN ALUFN_i = "101" ELSE
	         NOT (Y_i XOR X_i) WHEN ALUFN_i = "110" ELSE
	         (OTHERS => '0');

END dataflow;
