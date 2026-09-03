LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------
ENTITY topsync IS
  GENERIC (n : INTEGER := 16);
  PORT 
  (  
		  Y_i,X_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  ALUFN_i : IN STD_LOGIC_VECTOR (4 DOWNTO 0);
		  ENA,RST,CLK: IN STD_LOGIC;
		  PWM_o: OUT STD_LOGIC
  ); 
END topsync;
------------- complete the top Architecture code --------------

ARCHITECTURE struct OF topsync IS 
	SIGNAL pwm_x, pwm_y : std_logic_vector(n-1 DOWNTO 0);
	SIGNAL pwm_alufn : std_logic_vector(1 DOWNTO 0);
	
	
BEGIN
---------------------------------------------------------------

	pwm_x <= X_i(n-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "00" else (others => '0');

	pwm_y <= Y_i(n-1 DOWNTO 0) when ALUFN_i (4 downto 3) = "00" else (others => '0');
			
	pwm_alufn <= ALUFN_i (1 downto 0) when ALUFN_i (4 downto 3) = "00" else (others => '0');
---------------------------------------------------------------

	PWMModule	: PWM GENERIC MAP(n) PORT MAP (
						x_i => pwm_x,
						y_i => pwm_y,
						ENA => ENA,
						RST => RST,
						CLK => CLK,
						mode => pwm_alufn,
						PWM_o => PWM_o
						);

END struct;


