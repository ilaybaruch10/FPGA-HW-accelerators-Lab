LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;
--------------------------------------------------------
-- Entity      : Shifter
-- Description : Generic n-bit Barrel Shifter.
--               ALUFN_i(0) selects the shift direction:
--               ALUFN="000" => SHL: shift Y left  by X(k-1:0) positions
--               ALUFN="001" => SHR: shift Y right by X(k-1:0) positions
--               others      => res_o = 0, Cout_o = 0
--               Structural: k stages of n 2:1 muxes (barrel shifter).
--               NOTE: sll/srl operators are FORBIDDEN per spec.
--               Uses GENERATE concurrent statements as required.
-- Date        : 30/03/2026
--------------------------------------------------------
ENTITY Shifter IS
	GENERIC (n : INTEGER := 8;
	         k : INTEGER := 3);  -- k = log2(n)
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
	-- 2D array type: k+1 stages, each n bits wide
	TYPE stage_array IS ARRAY(0 TO k) OF STD_LOGIC_VECTOR(n-1 DOWNTO 0);

	-- Left-shift pipeline: sl(j) is the data after j left-shift stages
	SIGNAL sl : stage_array;
	-- Right-shift pipeline: sr(j) is the data after j right-shift stages
	SIGNAL sr : stage_array;
	-- Intermediate result before undefined-op zeroing
	SIGNAL res_inter : STD_LOGIC_VECTOR(n-1 DOWNTO 0);

BEGIN
	-- Both pipelines start from the same input Y
	sl(0) <= Y_i;
	sr(0) <= Y_i;

	------------------------------------------------------------------------
	-- LEFT-SHIFT BARREL: stage j shifts by 2^j positions to the left.
	-- Bit i of output = bit (i - 2^j) of input  if X_i(j)='1' and i >= 2^j
	--                 = '0'                       if X_i(j)='1' and i <  2^j
	--                 = bit i of input            if X_i(j)='0'
	------------------------------------------------------------------------
	gen_sl : FOR j IN 0 TO k-1 GENERATE
		gen_sl_bit : FOR i IN 0 TO n-1 GENERATE
			-- Source bit is within range: pull from (i - 2^j)
			g_valid : IF i >= 2**j GENERATE
				sl(j+1)(i) <= sl(j)(i - 2**j) WHEN X_i(j) = '1' ELSE sl(j)(i);
			END GENERATE g_valid;
			-- Source bit is out of range: fill with zero
			g_zero : IF i < 2**j GENERATE
				sl(j+1)(i) <= '0' WHEN X_i(j) = '1' ELSE sl(j)(i);
			END GENERATE g_zero;
		END GENERATE gen_sl_bit;
	END GENERATE gen_sl;

	------------------------------------------------------------------------
	-- RIGHT-SHIFT BARREL: stage j shifts by 2^j positions to the right.
	-- Bit i of output = bit (i + 2^j) of input  if X_i(j)='1' and i+2^j < n
	--                 = '0'                       if X_i(j)='1' and i+2^j >= n
	--                 = bit i of input            if X_i(j)='0'
	------------------------------------------------------------------------
	gen_sr : FOR j IN 0 TO k-1 GENERATE
		gen_sr_bit : FOR i IN 0 TO n-1 GENERATE
			-- Source bit is within range: pull from (i + 2^j)
			g_valid : IF i + 2**j < n GENERATE
				sr(j+1)(i) <= sr(j)(i + 2**j) WHEN X_i(j) = '1' ELSE sr(j)(i);
			END GENERATE g_valid;
			-- Source bit is out of range: fill with zero
			g_zero : IF i + 2**j >= n GENERATE
				sr(j+1)(i) <= '0' WHEN X_i(j) = '1' ELSE sr(j)(i);
			END GENERATE g_zero;
		END GENERATE gen_sr_bit;
	END GENERATE gen_sr;

	-- Direction mux: choose left or right shifted final result
	res_inter <= sl(k) WHEN ALUFN_i(0) = '0' ELSE sr(k);

	-- Force output to 0 for undefined ALUFN values (per spec)
	res_o <= res_inter WHEN (ALUFN_i = "000" OR ALUFN_i = "001")
	         ELSE (OTHERS => '0');

	-- Cout: last bit shifted out
	-- SHL: bit that just left the MSB side = Y_i(n - shift_amount)
	-- SHR: bit that just left the LSB side = Y_i(shift_amount - 1)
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
