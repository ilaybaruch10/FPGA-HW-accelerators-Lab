-- aux_package.vhd
-- Component declarations for the LAB4 digital system.
-- Keeps system_top.vhd a pure structural composition.

LIBRARY ieee;
USE ieee.std_logic_1164.all;

PACKAGE aux_package IS

	---------------------------------------------------------------
	-- LAB1 combinational ALU and its building blocks
	---------------------------------------------------------------
	COMPONENT FA IS
		PORT (xi, yi, cin : IN  std_logic;
		      s, cout     : OUT std_logic);
	END COMPONENT;

	COMPONENT AdderSub IS
		GENERIC (n : INTEGER := 8);
		PORT (Y_i, X_i : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      ALUFN_i  : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		      res_o    : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      cout_o   : OUT STD_LOGIC);
	END COMPONENT;

	COMPONENT Shifter IS
		GENERIC (n : INTEGER := 8; k : INTEGER := 3);
		PORT (Y_i, X_i : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      ALUFN_i  : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		      res_o    : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      Cout_o   : OUT STD_LOGIC);
	END COMPONENT;

	COMPONENT Logic IS
		GENERIC (n : INTEGER := 8);
		PORT (Y_i, X_i : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      ALUFN_i  : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		      res_o    : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0));
	END COMPONENT;

	COMPONENT alu IS
		GENERIC (n : INTEGER := 8; k : integer := 3; m : integer := 4);
		PORT (Y_i, X_i : IN  STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		      ALUFN_i  : IN  STD_LOGIC_VECTOR (4 DOWNTO 0);
		      ALUout_o : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		      Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC);
	END COMPONENT;

	-- Timing-analysis fixture for the combinational subpart (Figure 1)
	COMPONENT alu_timing IS
		GENERIC (n : INTEGER := 8; k : INTEGER := 3; m : INTEGER := 4);
		PORT (clk_i, rst_i : IN  STD_LOGIC;
		      Y_i, X_i     : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      ALUFN_i      : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
		      ALUout_o     : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC);
	END COMPONENT;

	---------------------------------------------------------------
	-- LAB4 additions
	---------------------------------------------------------------
	COMPONENT pwm_unit IS
		PORT (clk_i, rst_i, ena_i : IN  STD_LOGIC;
		      mode_i              : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
		      Y_i, X_i            : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
		      pwm_o               : OUT STD_LOGIC);
	END COMPONENT;

	COMPONENT seg7 IS
		PORT (nibble_i : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		      seg_o    : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
	END COMPONENT;

	COMPONENT pll IS
		PORT (areset : IN  STD_LOGIC := '0';
		      inclk0 : IN  STD_LOGIC := '0';
		      c0     : OUT STD_LOGIC;
		      locked : OUT STD_LOGIC);
	END COMPONENT;

	COMPONENT digital_system IS
		GENERIC (n : INTEGER := 8; k : INTEGER := 3; m : INTEGER := 4);
		PORT (clk_i, rst_i, ena_i : IN  STD_LOGIC;
		      Y_i, X_i  : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
		      ALUFN_i   : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
		      ALUout_o  : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		      Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC;
		      PWMout_o  : OUT STD_LOGIC);
	END COMPONENT;

	COMPONENT io_wrapper IS
		PORT (clk_i  : IN  STD_LOGIC;
		      SW     : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
		      KEY    : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		      ALUout_i : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
		      N_i, C_i, Z_i, V_i : IN STD_LOGIC;
		      Ywide_o : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
		      Xwide_o : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
		      ALUFN_o : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		      pwm_ena_o, pwm_rst_o : OUT STD_LOGIC;
		      LEDR   : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
		      HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
	END COMPONENT;

	COMPONENT system_top IS
		PORT (CLOCK_50 : IN  STD_LOGIC;
		      SW       : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
		      KEY      : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		      LEDR     : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
		      HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0);
		      GPIO_9   : OUT STD_LOGIC);
	END COMPONENT;

END aux_package;
