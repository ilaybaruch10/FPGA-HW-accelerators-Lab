-- system_top.vhd
-- LAB4 system top-level. Purely STRUCTURAL: only component instantiations
-- and signal interconnect, no behavioral logic.
--
-- Building blocks:
--   pll            : 50 MHz CLOCK_50 -> 2 MHz MCLK
--   io_wrapper     : DE2-115 SW/KEY input registers, HEX/LEDR output mapping
--   digital_system : the DUT core (combinational ALU + synchronous PWM)

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

ENTITY system_top IS
	PORT (
		CLOCK_50 : IN  STD_LOGIC;
		SW       : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
		KEY      : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		LEDR     : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
		HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0);
		GPIO_9   : OUT STD_LOGIC
	);
END system_top;

ARCHITECTURE struct OF system_top IS
	SIGNAL mclk     : STD_LOGIC;

	SIGNAL Y16, X16 : STD_LOGIC_VECTOR(15 DOWNTO 0);

	SIGNAL ALUFN    : STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL ALUout   : STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL Nf, Cf, Zf, Vf : STD_LOGIC;

	SIGNAL pwm_ena, pwm_rst, pwm_out : STD_LOGIC;
BEGIN

	-- 50 MHz -> 2 MHz PLL
	u_pll : pll
		PORT MAP (
			areset => '0',
			inclk0 => CLOCK_50,
			c0     => mclk,
			locked => OPEN
		);

	-- DE2-115 I/O wrapper (clocked on MCLK to share the system clock)
	u_io : io_wrapper
		PORT MAP (
			clk_i     => mclk,
			SW        => SW,
			KEY       => KEY,
			ALUout_i  => ALUout,
			N_i       => Nf,
			C_i       => Cf,
			Z_i       => Zf,
			V_i       => Vf,
			Ywide_o   => Y16,
			Xwide_o   => X16,
			ALUFN_o   => ALUFN,
			pwm_ena_o => pwm_ena,
			pwm_rst_o => pwm_rst,
			LEDR      => LEDR,
			HEX0 => HEX0, HEX1 => HEX1, HEX2 => HEX2,
			HEX3 => HEX3, HEX4 => HEX4, HEX5 => HEX5
		);

	-- DUT core: combinational ALU + synchronous PWM
	u_ds : digital_system
		GENERIC MAP (n => 8, k => 3, m => 4)
		PORT MAP (
			clk_i    => mclk,
			rst_i    => pwm_rst,
			ena_i    => pwm_ena,
			Y_i      => Y16,
			X_i      => X16,
			ALUFN_i  => ALUFN,
			ALUout_o => ALUout,
			Nflag_o  => Nf,
			Cflag_o  => Cf,
			Zflag_o  => Zf,
			Vflag_o  => Vf,
			PWMout_o => pwm_out
		);

	GPIO_9 <= pwm_out;

END struct;
