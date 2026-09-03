LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------

ENTITY topcomb IS
  GENERIC (n : INTEGER := 16;
		   k : integer := 3;   -- k=log2(n)
		   m : integer := 4	); -- m=2^(k-1)
  PORT 
  (  
		  Y_i,X_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  ALUFN_i : IN STD_LOGIC_VECTOR (4 DOWNTO 0);
		  ALUout_o: OUT STD_LOGIC_VECTOR(n/2-1 downto 0);
		  Nflag_o,Cflag_o,Zflag_o,Vflag_o: OUT STD_LOGIC
		  
  ); 
END topcomb;
------------- complete the top Architecture code --------------

ARCHITECTURE struct OF topcomb IS
	SIGNAL Addersub_x, AdderSub_y, Logic_x, Logic_y, Shifter_x, Shifter_y,ALU_TEMP, ZERO_VEC : std_logic_vector(n/2-1 DOWNTO 0);
	SIGNAL AdderSub_alufn, Logic_alufn, Shifter_alufn : std_logic_vector(2 DOWNTO 0);
	SIGNAL AdderSub_out, Logic_out, Shifter_out : std_logic_vector(n/2-1 DOWNTO 0);
	SIGNAL AdderSub_carryout, Logic_carryout, Shifter_carryout,v_flow : std_logic ;
	
	
BEGIN


---------------------------------------------------------------

	AdderSub_x <= X_i(n/2-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "01" else (others => '0');

	AdderSub_y <= Y_i(n/2-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "01" else (others => '0');
			
	AdderSub_alufn <= ALUFN_i (2 downto 0) when ALUFN_i (4 downto 3) = "01" else (others => '0');
			

---------------------------------------------------------------

	Logic_x <= X_i(n/2-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "11" else (others => '0');
			
	Logic_y <= Y_i(n/2-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "11" else (others => '0');
			
	Logic_alufn <= ALUFN_i (2 downto 0) when ALUFN_i (4 downto 3) = "11" else (others => '0');
			

		
----------------------------------------------------------------


	Shifter_x <= X_i(n/2-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "10" else (others => '0');
			
	Shifter_y <= Y_i(n/2-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "10" else (others => '0');
			
	Shifter_alufn <= ALUFN_i (2 downto 0) when ALUFN_i (4 downto 3) = "10" else (others => '0');
			

-----------------------------------------------------------------

	AdderSubMoudle : AdderSub GENERIC MAP(n/2) PORT MAP(
						x =>AdderSub_x, 
						y => AdderSub_y, 
						alufn =>AdderSub_alufn, 
						carry_out => AdderSub_carryout, 
						result => AdderSub_out
						);
	
	LogicModule: Logic GENERIC MAP(n/2) PORT MAP(
						x => Logic_x,
						y => Logic_y, 
						alufn => Logic_alufn, 
						res => Logic_out
						); 
					
	ShifterModule	: Shifter GENERIC MAP(n/2,k) PORT MAP(
						x => Shifter_x,
						y => Shifter_y,
						dir => Shifter_alufn,
						carry_out => Shifter_carryout, 
						res => Shifter_out
						);	
	

-------------------------------------------------------------------

	
	Cflag_o <= '1' when ((AdderSub_carryout = '1' and ALUFN_i (4 downto 3) = "01") or 
			   (Shifter_carryout = '1' and ALUFN_i (4 downto 3) = "10")) else
		   	   '0';

	ALUout_o <= AdderSub_out when ALUFN_i (4 downto 3) = "01" else
		    Logic_out when ALUFN_i (4 downto 3) = "11" else
		    Shifter_out when ALUFN_i (4 downto 3) = "10" else
		    (others => '0');

	ALU_TEMP <= AdderSub_out when ALUFN_i (4 downto 3) = "01" else
		    Logic_out when ALUFN_i (4 downto 3) = "11" else
		    Shifter_out when ALUFN_i (4 downto 3) = "10" else
		    (others => '0');

	Nflag_o <= '1' when ALU_TEMP(n/2-1)= '1' else
		   '0';
		
	ZERO_VEC <= (others => '0');
	Zflag_o <= '1' when ALU_TEMP = ZERO_VEC else
		   '0';

	Vflag_o <= '1' when (ALUFN_i = "01010" and X_i(n/2-1)='1' and ALU_TEMP(n/2-1)='1') else
		   '1' when (ALUFN_i = "01000") and (Y_i(n/2-1)='1' and X_i(n/2-1)= '1') and (AdderSub_out(n/2-1)= '0') else
			'1' when (ALUFN_i = "01000") and (Y_i(n/2-1)='0' and X_i(n/2-1)= '0') and (AdderSub_out(n/2-1)= '1') else
			'1' when (ALUFN_i = "01001") and (Y_i(n/2-1)='0' and X_i(n/2-1)= '1') and (AdderSub_out(n/2-1)= '1') else
			'1' when (ALUFN_i = "01001") and (Y_i(n/2-1)='1' and X_i(n/2-1)= '0') and (AdderSub_out(n/2-1)= '0') else
			'1' when (ALUFN_i = "01011") and (Y_i(7 downto 0)="11111111") else
			'1' when (ALUFN_i = "01100") and (Y_i(7 downto 0)="00000000") else
			'0';

	
			 
END struct;

