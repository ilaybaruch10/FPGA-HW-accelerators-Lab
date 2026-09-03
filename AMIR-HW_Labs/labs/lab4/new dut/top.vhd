LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------

ENTITY top IS
  GENERIC (n : INTEGER := 16;
		   k : integer := 3;   -- k=log2(n)
		   m : integer := 4	); -- m=2^(k-1)
  PORT 
  (  
		  Y_i,X_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  ALUFN_i : IN STD_LOGIC_VECTOR (4 DOWNTO 0);
		  ENA,RST,CLK: IN STD_LOGIC;
		  ALUout_o: OUT STD_LOGIC_VECTOR(n/2-1 downto 0);
		  Nflag_o,Cflag_o,Zflag_o,Vflag_o,PWM_o: OUT STD_LOGIC
  ); 
END top;
------------- complete the top Architecture code --------------

ARCHITECTURE struct OF top IS 
	
BEGIN

	combinatorical  : topcomb GENERIC MAP(n,k,m) PORT MAP (
						x_i => X_i,
						y_i => Y_i,
						ALUFN_i => ALUFN_i,
						ALUout_o => ALUout_o,
						Nflag_o => Nflag_o,
						Cflag_o => Cflag_o,
						Zflag_o => Zflag_o,
						Vflag_o => Vflag_o
						);

	synchronous	: topsync GENERIC MAP(n) PORT MAP (
						x_i => X_i,
						y_i => Y_i,
						ENA => ENA,
						RST => RST,
						CLK => CLK,
						ALUFN_i => ALUFN_i,
						PWM_o => PWM_o
						);


	
			 
END struct;

