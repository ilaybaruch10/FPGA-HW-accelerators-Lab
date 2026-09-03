-- io_wrapper.vhd
-- DE2-115 input/output mapping per Figure 7 of the LAB4 task.
--
-- Inputs:
--   SW7..SW0  = data for the Y / X / ALUFN registers
--   SW9       = byte selector (0 = LOW byte, 1 = HIGH byte)
--   SW8       = PWM enable (switch): SW8='1' -> enabled, SW8='0' -> disabled
--   KEY3      = PWM reset  (active-low button): PRESSED ('0') -> reset asserted,
--               RELEASED ('1') -> normal run
--   KEY2      = latch ALUFN  (5 bits from SW4..SW0)
--   KEY1      = latch X byte (LOW if SW9=0, HIGH if SW9=1)
--   KEY0      = latch Y byte (LOW if SW9=0, HIGH if SW9=1)
--
-- Outputs:
--   Ywide_o, Xwide_o  : 16-bit (HIGH & LOW) -> digital_system (ALU taps low byte)
--   ALUFN_o           : latched 5-bit ALUFN
--   pwm_ena_o, pwm_rst_o : passthroughs from KEY3 / SW8
--   (PWM opcode gating ALUFN[4:3]="00" lives inside digital_system, per Figure 4)
--   HEX5..HEX4        : ALU result (ALUout)         -- always
--   HEX3..HEX2        : Y byte selected by SW9
--   HEX1..HEX0        : X byte selected by SW9
--   LEDR9..LEDR5      : latched ALUFN (debug echo)
--   LEDR4             : tied '0' (unused per figure)
--   LEDR3..LEDR0      : flags {N, C, Z, V}

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

ENTITY io_wrapper IS
	PORT (
		clk_i              : IN  STD_LOGIC;
		SW                 : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
		KEY                : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		ALUout_i           : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
		N_i, C_i, Z_i, V_i : IN  STD_LOGIC;
		Ywide_o            : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
		Xwide_o            : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
		ALUFN_o            : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
		pwm_ena_o          : OUT STD_LOGIC;
		pwm_rst_o          : OUT STD_LOGIC;
		LEDR               : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
		HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
	);
END io_wrapper;

ARCHITECTURE rtl OF io_wrapper IS
	-- Latched data registers (Y/X split into low/high 8-bit halves; ALUFN 5-bit)
	SIGNAL Y_low_q, Y_high_q : STD_LOGIC_VECTOR(7 DOWNTO 0) := (OTHERS => '0');
	SIGNAL X_low_q, X_high_q : STD_LOGIC_VECTOR(7 DOWNTO 0) := (OTHERS => '0');
	SIGNAL ALUFN_q           : STD_LOGIC_VECTOR(4 DOWNTO 0) := (OTHERS => '0');

	-- Level-sensitive load enables (KEYs are active-low when pressed)
	SIGNAL key0_n, key1_n, key2_n : STD_LOGIC;
	SIGNAL ld_Y_low,  ld_Y_high   : STD_LOGIC;
	SIGNAL ld_X_low,  ld_X_high   : STD_LOGIC;
	SIGNAL ld_ALUFN               : STD_LOGIC;

	-- HEX display nibbles
	SIGNAL Y_disp, X_disp         : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
	-- Active-low KEY decoding
	key0_n <= NOT KEY(0);
	key1_n <= NOT KEY(1);
	key2_n <= NOT KEY(2);

	-- Per-byte load enables qualified by SW9
	ld_Y_low  <= key0_n AND (NOT SW(9));
	ld_Y_high <= key0_n AND      SW(9);
	ld_X_low  <= key1_n AND (NOT SW(9));
	ld_X_high <= key1_n AND      SW(9);
	ld_ALUFN  <= key2_n;

	-- Y / X / ALUFN registers, clocked on the system clock
	regs : PROCESS (clk_i)
	BEGIN
		IF rising_edge(clk_i) THEN
			IF ld_Y_low  = '1' THEN Y_low_q  <= SW(7 DOWNTO 0); END IF;
			IF ld_Y_high = '1' THEN Y_high_q <= SW(7 DOWNTO 0); END IF;
			IF ld_X_low  = '1' THEN X_low_q  <= SW(7 DOWNTO 0); END IF;
			IF ld_X_high = '1' THEN X_high_q <= SW(7 DOWNTO 0); END IF;
			IF ld_ALUFN  = '1' THEN ALUFN_q  <= SW(4 DOWNTO 0); END IF;
		END IF;
	END PROCESS;

	-- 16-bit Y/X buses (HIGH & LOW) to digital_system; the ALU taps the
	-- low byte and the PWM uses the full 16 bits. Opcode gating is inside
	-- digital_system (Figure 4), so these are passed raw here.
	Ywide_o <= Y_high_q & Y_low_q;
	Xwide_o <= X_high_q & X_low_q;

	ALUFN_o   <= ALUFN_q;
	pwm_ena_o <= SW(8);        -- SW8 latches PWM enable on/off
	pwm_rst_o <= NOT KEY(3);   -- KEY3 (active-low): pressed -> reset the timer

	-- LEDR routing
	LEDR(9 DOWNTO 5) <= ALUFN_q;
	LEDR(4)          <= '0';
	LEDR(3)          <= N_i;
	LEDR(2)          <= C_i;
	LEDR(1)          <= Z_i;
	LEDR(0)          <= V_i;

	-- HEX display source selection (SW9 picks LOW vs HIGH byte for Y, X)
	Y_disp <= Y_high_q WHEN SW(9) = '1' ELSE Y_low_q;
	X_disp <= X_high_q WHEN SW(9) = '1' ELSE X_low_q;

	-- Seven-segment decoders
	hex5_u : seg7 PORT MAP (nibble_i => ALUout_i(7 DOWNTO 4), seg_o => HEX5);
	hex4_u : seg7 PORT MAP (nibble_i => ALUout_i(3 DOWNTO 0), seg_o => HEX4);
	hex3_u : seg7 PORT MAP (nibble_i => Y_disp  (7 DOWNTO 4), seg_o => HEX3);
	hex2_u : seg7 PORT MAP (nibble_i => Y_disp  (3 DOWNTO 0), seg_o => HEX2);
	hex1_u : seg7 PORT MAP (nibble_i => X_disp  (7 DOWNTO 4), seg_o => HEX1);
	hex0_u : seg7 PORT MAP (nibble_i => X_disp  (3 DOWNTO 0), seg_o => HEX0);

END rtl;
