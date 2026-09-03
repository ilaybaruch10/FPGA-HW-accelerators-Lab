-- pwm_unit.vhd
-- Synchronous subpart of the LAB4 digital system.
--
-- A 16-bit timer ramps 0..Y then wraps (EQUY) -> period = Y+1 cycles, matching
-- the sawtooth of Figure 5. The Y, X inputs and the 2-bit mode select drive
-- three PWM output modes:
--   mode "00" Set/Reset : SET output at timer==X, RESET at timer==Y  (high in (X,Y])
--   mode "01" Reset/Set : RESET output at timer==X, SET at timer==Y   (high in (Y..]/[..X])
--   mode "10" Toggle    : toggle output at timer==X (50% square, half-rate)
--
-- Output timing (consistency between X and Y):
--   The output is EVENT-driven, not comparison-driven. It changes on the
--   equX / equY pulses, so the X-edge and the Y-edge have the SAME one-cycle
--   latency (each lands exactly one clock after its event). A comparison-based
--   output ('timer >= X') makes the falling edge depend on the post-wrap value,
--   which costs an extra cycle on the Y side -- that asymmetry is removed here.
--
--   pwm_next is the combinational next value (before the register); pwm_q is the
--   registered output. When disabled (ena_i='0') the output is forced LOW.
--
-- Clock is the PLL-derived MCLK (2 MHz). RST and ENA are active-high, synchronous.

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY pwm_unit IS
	PORT (
		clk_i, rst_i, ena_i : IN  STD_LOGIC;
		mode_i              : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
		Y_i, X_i            : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
		pwm_o               : OUT STD_LOGIC
	);
END pwm_unit;

ARCHITECTURE rtl OF pwm_unit IS
	SIGNAL timer_q  : STD_LOGIC_VECTOR(15 DOWNTO 0) := (OTHERS => '0');
	SIGNAL pwm_q    : STD_LOGIC := '0';   -- registered output
	SIGNAL pwm_next : STD_LOGIC;          -- combinational next value (pre-register)
	SIGNAL equY     : STD_LOGIC;
	SIGNAL equX     : STD_LOGIC;
BEGIN

	equY <= '1' WHEN timer_q = Y_i ELSE '0';
	equX <= '1' WHEN timer_q = X_i ELSE '0';

	-- 16-bit timer: synchronous reset, enable, and Y-wrap (period = Y+1)
	timer_proc : PROCESS (clk_i)
	BEGIN
		IF rising_edge(clk_i) THEN
			IF rst_i = '1' THEN
				timer_q <= (OTHERS => '0');
			ELSIF ena_i = '1' THEN
				IF equY = '1' THEN
					timer_q <= (OTHERS => '0');
				ELSE
					timer_q <= timer_q + 1;
				END IF;
			END IF;
		END IF;
	END PROCESS;

	-- Combinational next output (event-driven -> equX and equY edges share the
	-- same 1-cycle latency). Holds between events.
	pwm_next <= '0'         WHEN (rst_i = '1' OR ena_i = '0')        ELSE
	            -- Mode 0 Set/Reset : set at X, reset at Y
	            '0'         WHEN (mode_i = "00" AND equY = '1')       ELSE
	            '1'         WHEN (mode_i = "00" AND equX = '1')       ELSE
	            -- Mode 1 Reset/Set : reset at X, set at Y
	            '1'         WHEN (mode_i = "01" AND equY = '1')       ELSE
	            '0'         WHEN (mode_i = "01" AND equX = '1')       ELSE
	            -- Mode 2 Toggle : flip at X
	            (NOT pwm_q) WHEN (mode_i = "10" AND equX = '1')       ELSE
	            -- otherwise hold the current level
	            pwm_q       WHEN (mode_i = "00" OR mode_i = "01" OR mode_i = "10") ELSE
	            '0';

	-- Single output register
	out_proc : PROCESS (clk_i)
	BEGIN
		IF rising_edge(clk_i) THEN
			pwm_q <= pwm_next;
		END IF;
	END PROCESS;

	pwm_o <= pwm_q;

END rtl;
