LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;
-------------------------------------
ENTITY segdecoder IS
  GENERIC (	n		: INTEGER := 4;
		Size		: integer := 7);
  PORT (data			: in STD_LOGIC_VECTOR (n-1 DOWNTO 0);
	seg 	  		: out STD_LOGIC_VECTOR (Size-1 downto 0));
END segdecoder;
--------------------------------------------------------------
ARCHITECTURE struct OF segdecoder IS
BEGIN
	-- Perform Operation according FN bits of ALUFN 
		seg  <= "1000000" when data="0000" else -- 0
				"1111001" when data="0001" else -- 1
				"0100100" when data="0010" else -- 2
				"0110000" when data="0011" else -- 3
				"0011001" when data="0100" else -- 4
				"0010010" when data="0101" else -- 5
				"0000010" when data="0110" else -- 6
				"1111000" when data="0111" else -- 7 
				"0000000" when data="1000" else -- 8 
				"0010000" when data="1001" else -- 9
				"0001000" when data="1010" else -- A
				"0000011" when data="1011" else -- B
				"1000110" when data="1100" else -- C
				"0100001" when data="1101" else -- D
				"0000110" when data="1110" else -- E
				"0001110" when data="1111" else -- F
				"1111111" ; -- None

					
END struct;
