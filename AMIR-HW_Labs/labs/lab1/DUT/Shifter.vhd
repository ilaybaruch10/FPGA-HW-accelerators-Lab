LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;
--------- Generic Adder/Subtractor module based on a single ripple carry adder ---------------

---------------------------------
ENTITY Shifter IS
  GENERIC (n : INTEGER := 8;
		   k : integer := 3 );
  	PORT (x,y: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		dir: IN STD_LOGIC_VECTOR(2 DOWNTO 0);
          	carry_out: OUT STD_LOGIC;
          	res: OUT STD_LOGIC_VECTOR(n-1 downto 0));
END Shifter;
---------AdderSub Architecture--------------------
ARCHITECTURE Shifter OF Shifter IS
	SUBTYPE vector is STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	TYPE matrix is ARRAY (k DOWNTO 0) of vector;
	signal row:matrix;
	signal carry:STD_LOGIC_VECTOR(k DOWNTO 0);
BEGIN
	first : FOR i in 0 to n-1 GENERATE
		row(0)(i) <= y(i) when dir="000" else
			     y(n-1-i);
	END GENERATE;
	carry(0) <= '0';


	shift: for j in 1 to k GENERATE
  	  	row(j)(2**(j-1)-1 DOWNTO 0) <= row(j-1)(2**(j-1)-1 DOWNTO 0) when x(j-1) = '0' else
           	                               (OTHERS => '0');
		row(j)(n-1 DOWNTO 2**(j-1)) <= row(j-1)(n-1 DOWNTO 2**(j-1)) when x(j-1) = '0' else
           	                               row(j-1)(n-1-2**(j-1) DOWNTO 0) ;

    		carry(j) <= carry(j-1) when x(j-1) = '0' else
               	    	    row(j-1)(n - 2**(j-1));  -- Ensure no index out of range
END GENERATE;

	backinv: FOR i in 0 to n-1 GENERATE
		res(i) <= row(k)(i) when dir="000" else
			  row(k)(n-1-i) when dir="001" else
			  '0';
	END GENERATE;	

	carry_out <= carry(k) when (dir="000" or dir="001") else
		     '0';
END Shifter;
