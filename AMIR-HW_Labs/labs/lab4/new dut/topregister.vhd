LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------

ENTITY topregister IS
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
END topregister;
------------- complete the top Architecture code --------------

ARCHITECTURE struct OF topregister IS 
		  SIGNAL Y,X: STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  SIGNAL ALUFN : STD_LOGIC_VECTOR (4 DOWNTO 0);
		  SIGNAL ALUout: STD_LOGIC_VECTOR(n/2-1 downto 0);
		  SIGNAL Nflag,Cflag,Zflag,Vflag: STD_LOGIC;
	
BEGIN

--- Inputs Register
	process (clk) 
	begin
		if rising_edge(clk) then 
			X <= X_i;
			Y <= Y_i;
			ALUFN <= ALUFN_i;
		end if;
	end process;


	combinatorical  : topcomb GENERIC MAP(n,k,m) PORT MAP (
						x_i => X,
						y_i => Y,
						ALUFN_i => ALUFN,
						ALUout_o => ALUout,
						Nflag_o => Nflag,
						Cflag_o => Cflag,
						Zflag_o => Zflag,
						Vflag_o => Vflag
						);

	--- Outputs Register
	process (clk) 
	begin
		if rising_edge(clk) then 
			ALUout_o <= ALUout;
			Zflag_o <= Zflag;
			Cflag_o <= Cflag;
			Nflag_o <= Nflag;
			Vflag_o <= Vflag;
			end if;
	end process;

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

