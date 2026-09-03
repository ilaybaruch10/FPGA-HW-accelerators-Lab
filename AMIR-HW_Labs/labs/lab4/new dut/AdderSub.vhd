LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

----------------------------------

ENTITY AdderSub IS
  GENERIC (n : INTEGER := 8);
 	 PORT (x,y : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
	       alufn : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		result : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0);
         	carry_out : OUT STD_LOGIC 
		);
      
END AdderSub ;
-----------------------------------
ARCHITECTURE AdderSub OF AdderSub IS
	signal x_temp, y_temp, x_flow : std_logic_vector(n-1 DOWNTO 0);
	SIGNAL cin : std_logic;
	SIGNAL reg : std_logic_vector(n-1 DOWNTO 0);
	signal s_1 : std_logic_vector(n-1 DOWNTO 0);
BEGIN

	gen_x_temp: for i in 0 to n-1 generate
		x_temp(i) <= '1' when (alufn= "100") else
			     (not x(i)) when (alufn="001"  or alufn="010") else
			      x(i) when (alufn="000") else
			      '0';
	end generate;


	gen_y_temp: for i in 0 to n-1 generate
		y_temp(i) <= '0' when (alufn= "010" or alufn="110" or alufn="111") else
					y(i);
	end generate;


	cin <= '1' when (alufn= "001" or alufn="010" or alufn="011" ) else
	       '0';


---------------------------------------
	first: FA port map(
			xi => x_temp(0),
			yi => y_temp(0),
			cin => cin,
			s => s_1(0),
			cout => reg(0)
			);

	rest : for i in 1 to n-1 generate
		chain : FA port map(
				xi => x_temp(i),
				yi => y_temp(i),
				cin => reg(i-1),
				s => s_1(i),
				cout => reg(i));
	end generate;
	
	result <= s_1 when (alufn= "000" or alufn="001" or alufn="010" or alufn= "011" or alufn="100") else
				y(3 downto 0)&y(7 downto 4) when (alufn="101") else
				"00000000";
	carry_out <= reg(n-1);

END AdderSub;
