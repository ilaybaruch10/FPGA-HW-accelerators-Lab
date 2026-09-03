-- digital_system.vhd
-- The LAB4 DUT proper (Figure 3 / Figure 4 "System Top Entity").
-- Two concurrent subparts:
--   * Combinational subpart : the LAB1 8-bit ALU (operates on the low byte)
--   * Synchronous subpart   : 16-bit timer + PWM unit
--
-- Per Figure 4, the PWM Y/X data and its enable are gated by the PWM opcode
-- (ALUFN[4:3]="00"): when the user selects an Arithmetic/Shift/Boolean opcode
-- the PWM is held idle, and vice-versa.
--
-- Y_i / X_i are 16-bit (PWM operand width). The ALU taps the low n bits.

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

ENTITY digital_system IS
	GENERIC (n : INTEGER := 8; k : INTEGER := 3; m : INTEGER := 4);
	PORT (
		clk_i, rst_i, ena_i : IN  STD_LOGIC;
		Y_i, X_i  : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
		ALUFN_i   : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
		ALUout_o  : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
		Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC;
		PWMout_o  : OUT STD_LOGIC
	);
END digital_system;

ARCHITECTURE struct OF digital_system IS
	SIGNAL pwm_active   : STD_LOGIC;
	SIGNAL Y_pwm, X_pwm : STD_LOGIC_VECTOR(15 DOWNTO 0);
	SIGNAL ena_pwm      : STD_LOGIC;
BEGIN

	-- Combinational subpart: 8-bit ALU on the low byte of Y/X
	u_alu : alu
		GENERIC MAP (n => n, k => k, m => m)
		PORT MAP (
			Y_i      => Y_i(n-1 DOWNTO 0),
			X_i      => X_i(n-1 DOWNTO 0),
			ALUFN_i  => ALUFN_i,
			ALUout_o => ALUout_o,
			Nflag_o  => Nflag_o,
			Cflag_o  => Cflag_o,
			Zflag_o  => Zflag_o,
			Vflag_o  => Vflag_o
		);

	-- Figure 4 gating: PWM runs only for PWM opcodes (ALUFN[4:3]="00")
	pwm_active <= '1' WHEN ALUFN_i(4 DOWNTO 3) = "00" ELSE '0';
	Y_pwm      <= Y_i WHEN pwm_active = '1' ELSE (OTHERS => '0');
	X_pwm      <= X_i WHEN pwm_active = '1' ELSE (OTHERS => '0');
	ena_pwm    <= ena_i AND pwm_active;

	-- Synchronous subpart: 16-bit timer + PWM (mode = ALUFN[1:0])
	u_pwm : pwm_unit
		PORT MAP (
			clk_i  => clk_i,
			rst_i  => rst_i,
			ena_i  => ena_pwm,
			mode_i => ALUFN_i(1 DOWNTO 0),
			Y_i    => Y_pwm,
			X_i    => X_pwm,
			pwm_o  => PWMout_o
		);

END struct;
