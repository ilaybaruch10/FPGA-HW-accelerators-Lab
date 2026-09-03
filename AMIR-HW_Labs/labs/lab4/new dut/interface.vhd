LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
--------- System Top IO interface with FPGA ---------------
-- Hardware Test Case: Digital System (ALU) Interface IO with FPGA board
-- ALU Inputs (Y,X,ALUFN) are outputs of three registers with KEYX enable and Switches[7:0] as register input
-- KEY0, KEY1, KEY2 - Y, ALUFN, X registers enable respectively
-- Switches[7:0] - Input for registers
-- Y connected to HEX3-HEX2
-- X connected to HEX0-HEX1
-- ALUFN connected to LEDR9-LEDR5
-- ALU Outputs goes to Leds and Hex
-------------------------------------
ENTITY interface IS
  GENERIC (	HEX_num : integer := 7;
		n	: INTEGER := 16;
		SWsize	: INTEGER := 10); 
  PORT (
		  clk  : in std_logic; -- for single tap
		  -- Switch Port
		  SW_i : in std_logic_vector(SWsize-1 downto 0);
		  -- Keys Ports
		  KEY0, KEY1, KEY2 , KEY3 : in std_logic;
		  -- 7 segment Ports
		  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5: out std_logic_vector(HEX_num-1 downto 0);
		  -- Leds Port
		  LEDs : out std_logic_vector(9 downto 0);
		  -- PWM_OUT
		  GPIO_9 : out std_logic   
  );
END interface;
------------------------------------------------
ARCHITECTURE struct OF interface IS 
	-- ALU Inputs
	signal X, Y 			 :std_logic_vector(n-1 downto 0);
	signal ALUout,X_temp, Y_temp 	 :std_logic_vector(n/2-1 downto 0);
	signal Nflag, Cflag, Zflag, Vflag,rst,ena, PWM_out, clk_pll, PLL_LOCKED:STD_LOGIC;
	signal ALUFN			 :std_logic_vector(4 downto 0);
BEGIN
	-------------------PLL -----------------------------
	pll_inst: PLL port map(
									inclk0 => clk,
									areset => '0',
									c0 => clk_pll, 
									locked => PLL_LOCKED
	);
	-------------------ALU Module -----------------------------
	TOPModule: 	top		port map(Y, X, ALUFN, ena, rst, clk_pll, ALUout, Nflag, Cflag, Zflag, Vflag, PWM_out);
	--TOPModule: 	topregister	port map(Y, X, ALUFN, ena, rst, clk, ALUout, Nflag, Cflag, Zflag, Vflag, PWM_out);--with register for longest path and fmax
	---------------------X,Y mux select MSB/LSB-----------------------------
	
	X_temp <= X(7 downto 0) when SW_i(9)='0' else
		  X(15 downto 8);

	Y_temp <= Y(7 downto 0) when SW_i(9)='0' else
		  Y(15 downto 8);
	---------------------7 Segment Decoder-----------------------------
	-- Display X on 7 segment
	DecoderModuleXHex0: 	segdecoder	port map(X_temp(3 downto 0) , HEX0);
	DecoderModuleXHex1: 	segdecoder	port map(X_temp(7 downto 4) , HEX1);
	-- Display Y on 7 segment
	DecoderModuleXHex2: 	segdecoder	port map(Y_temp(3 downto 0) , HEX2);
	DecoderModuleXHex3: 	segdecoder	port map(Y_temp(7 downto 4) , HEX3);
	-- Display ALU output on 7 segment
	DecoderModuleOutHex4: 	segdecoder	port map(ALUout(3 downto 0) , HEX4);
	DecoderModuleOutHex5: 	segdecoder	port map(ALUout(7 downto 4) , HEX5);
	--------------------LEDS Binding-------------------------
	LEDs(0) <= Nflag;
	LEDs(1) <= Cflag;
	LEDs(2) <= Zflag;
	LEDs(3) <= Vflag;
	LEDs(9 downto 5) <= ALUFN;
	GPIO_9 <= PWM_out;
	rst <= not(KEY3);
	ena <= sw_i(8);
	--LEDs(4) <= clk;
	-------------------Keys Binding--------------------------
	process(KEY0, KEY1, KEY2, KEY3) 
	begin
	--	if rising_edge(clk) then
			if (KEY0 = '0' and SW_i(9)='0') then
				Y(7 downto 0)  <= SW_i(7 downto 0);
				end if;
			if (KEY0 = '0' and SW_i(9)='1') then
				Y(15 downto 8)  <= SW_i(7 downto 0);
				end if;
			if KEY2 = '0'  then
				ALUFN <= SW_i(4 downto 0);
				end if;
			if (KEY1 = '0' and SW_i(9)='0') then
				X(7 downto 0)	<= SW_i(7 downto 0);
				end if;
			if (KEY1 = '0' and SW_i(9)='1') then
				X(15 downto 8)	<= SW_i(7 downto 0);	
				end if;
--		end if;
	end process;



	
	 
END struct;
