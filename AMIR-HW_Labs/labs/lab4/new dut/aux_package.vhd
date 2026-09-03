library IEEE;
use ieee.std_logic_1164.all;

package aux_package is
--------------------------------------------------------

component topcomb IS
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
END component;

--------------------------------------------------------- 
 
	component FA is
		PORT (xi, yi, cin: IN std_logic;
			      s, cout: OUT std_logic);
	end component;

---------------------------------------------------------	

	component AdderSub IS
	GENERIC (n : INTEGER := 8);
	PORT (x,y : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
	      alufn : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
              carry_out	: OUT STD_LOGIC;
              result : OUT STD_LOGIC_VECTOR(n-1 downto 0)
	      );
	END component;

------------------------------------------------------

	component Shifter IS
	GENERIC (n: INTEGER := 8;
		 k: INTEGER := 3);
	PORT    (x,y: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		dir: IN STD_LOGIC_VECTOR(2 DOWNTO 0);
          	carry_out: OUT STD_LOGIC;
          	res: OUT STD_LOGIC_VECTOR(n-1 downto 0));
	END component;

---------------------------------------------------------

	component Logic IS
	  GENERIC (n : INTEGER := 8);
	  PORT (x,y: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		alufn : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
		res : OUT STD_LOGIC_VECTOR(n-1 downto 0));
	END component;

----------------------------------------------------------
component PWM IS
  GENERIC (n : INTEGER := 16); 
  PORT 
  (  
	y_i,x_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  mode : IN STD_LOGIC_VECTOR (1 DOWNTO 0);
		  ENA,RST,CLK : IN STD_LOGIC ; 
		  PWM_o: OUT STD_LOGIC	  
  ); 
END component;
----------------------------------------------------------
component topsync IS
  GENERIC (n : INTEGER := 16); 
  PORT 
  (  
		  Y_i,X_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  ALUFN_i : IN STD_LOGIC_VECTOR (4 DOWNTO 0);
		  ENA,RST,CLK: IN STD_LOGIC;
		  PWM_o: OUT STD_LOGIC
  ); 
END component;
----------------------------------------------------------
component top IS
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
END component;
----------------------------------------------------------
component segdecoder IS
   GENERIC (	n		: INTEGER := 4;
		Size		: integer := 7);
  PORT (data			: in STD_LOGIC_VECTOR (n-1 DOWNTO 0);
	seg 	  		: out STD_LOGIC_VECTOR (Size-1 downto 0));
END component;
----------------------------------------------------------
component interface IS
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
END component;
------------------------------------------------

component topregister IS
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
END component;
-------------------------------------
component PLL IS
	PORT
	(
		areset		: IN STD_LOGIC  := '0';
		inclk0		: IN STD_LOGIC  := '0';
		c0		: OUT STD_LOGIC ;
		locked		: OUT STD_LOGIC 
	);
END component;
-------------------------------------

end aux_package;
	
	
	
	
	
	
	
	
	
	
	

