LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------

ENTITY PWM IS
  GENERIC (n : INTEGER := 16); 
  PORT 
  (  
	y_i,x_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  mode : IN STD_LOGIC_VECTOR (1 DOWNTO 0);
		  ENA,RST,CLK : IN STD_LOGIC ; 
		  PWM_o: OUT STD_LOGIC	  
  ); 
END PWM;

ARCHITECTURE struct OF PWM IS 
	SIGNAL counter : std_logic_vector(n-1 DOWNTO 0) := (others =>'0');
	SIGNAL counter_temp : std_logic_vector(n-1 DOWNTO 0) ;
	SIGNAL equy,set_mode,set_bar_mode : std_logic ;
	SIGNAL toggle_mode : std_logic :='0' ;
BEGIN
	process(clk)
  	begin
		if (clk'event and clk='1') then
			if ENA = '0' then counter_temp(n-1 downto 0) <= counter(n-1 downto 0);
        		elsif equy = '1' then counter_temp(n-1 downto 0) <= (others => '0');
        		else counter_temp(n-1 downto 0) <= counter + 1;
        		end if;
    		end if;
	end process;
  	
	counter <= (others => '0') when RST='1' else
		   counter_temp;

	process(clk)
	begin
		if (clk'event and clk='1') then

			if ((counter <= y_i-1) and (counter >= x_i) and (mode="00")) then set_mode <='1';
			elsif mode="00" then set_mode <='0';
			end if;


			if ((counter <= y_i-1) and (counter >= x_i) and (mode="01")) then set_bar_mode <= '0';
			elsif mode="01" then set_bar_mode <='1';
			end if;
			
			if ((counter = x_i) and (mode ="10")) then toggle_mode <= (toggle_mode xor '1');
			end if;

		end if;
		
	if (counter >= y_i-1) then equy <=  '1';
			else equy <='0';
			end if;
			
	end process;

	PWM_o <= unaffected when ENA='0' else
		 '0' when (x_i > y_i) else
		 set_mode when mode = "00" else
		 set_bar_mode when mode ="01" else
		 toggle_mode when mode ="10" else
		 unaffected; --depends if we need to save or set to zero when we are on other ALUFN state

END struct;
