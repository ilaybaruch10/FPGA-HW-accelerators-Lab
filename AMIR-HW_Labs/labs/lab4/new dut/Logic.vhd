LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

----------------------------------

ENTITY Logic IS
  GENERIC (n : INTEGER := 8);
 	 PORT (x,y : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
	       alufn : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
               res : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0)
	);
      
END Logic;
-----------------------------------
ARCHITECTURE Logic OF Logic IS
	
BEGIN

	gen_logic : for i in 0 to n-1 generate
		res(i) <=  (not y(i)) when alufn= "000" else
			   (y(i) or x(i)) when alufn= "001" else
			   (y(i) and x(i)) when alufn= "010" else
			   (y(i) xor x(i)) when alufn= "011" else
                           (not (y(i) or x(i))) when alufn= "100" else
			   (not (y(i) and x(i))) when alufn= "101" else
                           (y(i) xnor x(i)) when alufn= "110" else
			   '0';
	end generate;

END Logic;
