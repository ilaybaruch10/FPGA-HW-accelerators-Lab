LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;


ENTITY Shifter IS
	GENERIC (n : INTEGER := 8;
	         k : INTEGER := 3);  
	PORT (
		Y_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		X_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		ALUFN_i : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		res_o   : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		Cout_o  : OUT STD_LOGIC
	);
END Shifter;
--------------------------------------------------------
ARCHITECTURE struct OF Shifter IS
	TYPE stage_array IS ARRAY(0 TO k) OF STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL sl : stage_array;
	SIGNAL sr : stage_array;
	SIGNAL res_inter : STD_LOGIC_VECTOR(n-1 DOWNTO 0);


BEGIN
	sl(0) <= Y_i;
	sr(0) <= Y_i;

	------------------------------------------------------------------------
	-- LEFT-SHIFT BARREL: stage j shifts by 2^j positions to the left.
	------------------------------------------------------------------------
	gen_sl : FOR j IN 0 TO k-1 GENERATE
		gen_sl_bit : FOR i IN 0 TO n-1 GENERATE
			g_valid : IF i >= 2**j GENERATE
				sl(j+1)(i) <= sl(j)(i - 2**j) WHEN X_i(j) = '1' ELSE sl(j)(i);
			END GENERATE g_valid;
			g_zero : IF i < 2**j GENERATE
				sl(j+1)(i) <= '0' WHEN X_i(j) = '1' ELSE sl(j)(i);
			END GENERATE g_zero;
		END GENERATE gen_sl_bit;
	END GENERATE gen_sl;

	------------------------------------------------------------------------
	-- RIGHT-SHIFT BARREL: stage j shifts by 2^j positions to the right.
	------------------------------------------------------------------------
	gen_sr : FOR j IN 0 TO k-1 GENERATE
		gen_sr_bit : FOR i IN 0 TO n-1 GENERATE
			g_valid : IF i + 2**j < n GENERATE
				sr(j+1)(i) <= sr(j)(i + 2**j) WHEN X_i(j) = '1' ELSE sr(j)(i);
			END GENERATE g_valid;
			g_zero : IF i + 2**j >= n GENERATE
				sr(j+1)(i) <= '0' WHEN X_i(j) = '1' ELSE sr(j)(i);
			END GENERATE g_zero;
		END GENERATE gen_sr_bit;
	END GENERATE gen_sr;

	-- Direction mux: choose left or right shifted final result
	res_inter <= sl(k) WHEN ALUFN_i(0) = '0' ELSE sr(k);

	-- Force output to 0 for undefined ALUFN values 
	res_o <= res_inter WHEN (ALUFN_i = "000" OR ALUFN_i = "001")
	         ELSE (OTHERS => '0');

	
	
	Cout_o <= Y_i(n - CONV_INTEGER(X_i(k-1 DOWNTO 0)))
	              WHEN (ALUFN_i = "000" AND
	                    CONV_INTEGER(X_i(k-1 DOWNTO 0)) >= 1 AND
	                    CONV_INTEGER(X_i(k-1 DOWNTO 0)) <= n-1) ELSE
	          Y_i(CONV_INTEGER(X_i(k-1 DOWNTO 0)) - 1)
	              WHEN (ALUFN_i = "001" AND
	                    CONV_INTEGER(X_i(k-1 DOWNTO 0)) >= 1 AND
	                    CONV_INTEGER(X_i(k-1 DOWNTO 0)) <= n-1) ELSE
	          '0';

END struct;
