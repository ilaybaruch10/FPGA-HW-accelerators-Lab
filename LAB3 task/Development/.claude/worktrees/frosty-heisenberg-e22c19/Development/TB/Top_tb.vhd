library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use work.aux_package.all;
------------------------------------------------------------------------
-- Top_tb.vhd
--
-- INTEGRATION TEST for the SRMC DUT (Top = Control + Datapath).
--
-- The TB does NOT manually drive any control signal -- the Control
-- FSM does that itself. The TB only:
--   1. Drives clk, rst, ena.
--   2. Programs ITCM and DTCM via the TB-access ports (TBactive='1').
--   3. Switches to CPU mode (TBactive='0', ena='1').
--   4. Waits for the 'done' pulse from Control (or a timeout).
--   5. Switches back to TB mode and reads DTCM to verify the result.
--
-- Test program (inline, no SW-QA files):
--   addr  hex   instruction        notes
--   ------------------------------------------------------------------
--    0   C105   mov r1, 5          immediate
--    1   C207   mov r2, 7          immediate
--    2   0312   add r3, r1, r2     R3=12  ; C=0 Z=0 N=0
--    3   1421   sub r4, r2, r1     R4=2   ; C=1 (no borrow)
--    4   8002   jc  +2             Cflag=1 -> branch taken to addr 8
--    5   C5FF   mov r5, 0xFF       SKIPPED if jc works
--    6   C6FF   mov r6, 0xFF       SKIPPED
--    7   C7FF   mov r7, 0xFF       SKIPPED
--    8   2812   and r8, r1, r2     R8  = 5&7 = 5
--    9   3912   or  r9, r1, r2     R9  = 5|7 = 7
--   10   4A12   xor r10,r1, r2     R10 = 5^7 = 2
--   11   1B12   sub r11,r1, r2     R11 = 0xFFFE ; C=0 (borrow), N=1
--   12   8001   jc  +1             Cflag=0 -> NOT taken, fall through
--   13   E300   st  r3, 0(r0)      M[0] <- 12
--   14   D500   ld  r5, 0(r0)      R5  <- 12 (overwrites the skipped imm)
--   15   F000   done               one-cycle 'done' pulse
--
-- Coverage exercised at Top level:
--   * mov, add, sub, st, ld, done   (re-confirmed at integration)
--   * and, or, xor                   (logical ALU paths)
--   * sub with borrow (Cflag=0)      (other Cflag direction)
--   * Nflag=1 result                 (R11=0xFFFE has MSB=1)
--   * jc taken  (Cflag=1, forward)   ** branch path
--   * jc not-taken (Cflag=0)         ** branch fallthrough
--
-- End-of-run check: M[0] must equal 0x000C.
------------------------------------------------------------------------
entity Top_tb is
end Top_tb;
------------------------------------------------------------------------
architecture sim of Top_tb is

	constant Dwidth	: integer := 16;
	constant MAwidth	: integer := 6;
	constant CLK_P	: time    := 20 ns;
	constant TIMEOUT_NS : time := 50 us;  -- generous safety net

	-- Top ports
	signal clk, rst, ena   : std_logic := '0';
	signal done            : std_logic;

	signal TBactive        : std_logic := '1';
	signal ITCM_tb_wr      : std_logic := '0';
	signal ITCM_tb_addr_in : std_logic_vector(MAwidth-1 downto 0) := (others => '0');
	signal ITCM_tb_in      : std_logic_vector(Dwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_wr      : std_logic := '0';
	signal DTCM_tb_addr_in : std_logic_vector(MAwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_addr_out: std_logic_vector(MAwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_in      : std_logic_vector(Dwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_out     : std_logic_vector(Dwidth-1 downto 0);

	signal sim_done : boolean := false;

begin
	------------------------------------------------------------------
	-- DUT (Top)
	------------------------------------------------------------------
	U_DUT : Top
		generic map(Dwidth   => Dwidth,
						RFAwidth => 4,
						MAwidth  => MAwidth,
						Mdept    => 64)
		port map(
			clk             => clk,
			rst             => rst,
			ena             => ena,
			done            => done,
			TBactive        => TBactive,
			ITCM_tb_wr      => ITCM_tb_wr,
			ITCM_tb_addr_in => ITCM_tb_addr_in,
			ITCM_tb_in      => ITCM_tb_in,
			DTCM_tb_wr      => DTCM_tb_wr,
			DTCM_tb_addr_in => DTCM_tb_addr_in,
			DTCM_tb_addr_out=> DTCM_tb_addr_out,
			DTCM_tb_in      => DTCM_tb_in,
			DTCM_tb_out     => DTCM_tb_out
		);

	------------------------------------------------------------------
	-- Clock
	------------------------------------------------------------------
	clk_proc: process
	begin
		while not sim_done loop
			clk <= '0'; wait for CLK_P/2;
			clk <= '1'; wait for CLK_P/2;
		end loop;
		wait;
	end process;

	------------------------------------------------------------------
	-- Stimulus
	------------------------------------------------------------------
	stim: process

		-- Write one word into ITCM via TB ports (consumes one clock).
		procedure itcm_write(addr : integer; word : std_logic_vector(15 downto 0)) is
		begin
			ITCM_tb_addr_in <= conv_std_logic_vector(addr, MAwidth);
			ITCM_tb_in      <= word;
			ITCM_tb_wr      <= '1';
			wait until rising_edge(clk);
			ITCM_tb_wr      <= '0';
		end procedure;

	begin
		---------------------------------------------------------------
		-- 1. RESET phase  (CPU halted, TB owns the memories)
		--    IMPORTANT: keep rst='1' DURING the ITCM-load loop.
		--    Reason: while rst=0 and ena=0, the Control FSM is frozen
		--    in S_FETCH whose outputs (IRin=1, PCin=1) still drive the
		--    Datapath. That would spuriously increment PC and latch
		--    garbage into IR on every clock during init. Holding rst=1
		--    keeps all Datapath flops at 0 so init is clean.
		---------------------------------------------------------------
		TBactive <= '1';
		ena      <= '0';
		rst      <= '1';
		wait for 3*CLK_P;

		---------------------------------------------------------------
		-- 2. Program ITCM with the test (rst stays asserted)
		---------------------------------------------------------------
		itcm_write( 0, x"C105");  -- mov r1, 5
		itcm_write( 1, x"C207");  -- mov r2, 7
		itcm_write( 2, x"0312");  -- add r3, r1, r2
		itcm_write( 3, x"1421");  -- sub r4, r2, r1     (Cflag=1)
		itcm_write( 4, x"8002");  -- jc  +2             taken -> addr 8
		itcm_write( 5, x"C5FF");  -- mov r5, 0xFF       skipped
		itcm_write( 6, x"C6FF");  -- mov r6, 0xFF       skipped
		itcm_write( 7, x"C7FF");  -- mov r7, 0xFF       skipped
		itcm_write( 8, x"2812");  -- and r8, r1, r2
		itcm_write( 9, x"3912");  -- or  r9, r1, r2
		itcm_write(10, x"4A12");  -- xor r10, r1, r2
		itcm_write(11, x"1B12");  -- sub r11, r1, r2    (Cflag=0, N=1)
		itcm_write(12, x"8001");  -- jc  +1             not taken -> fall through
		itcm_write(13, x"E300");  -- st  r3, 0(r0)
		itcm_write(14, x"D500");  -- ld  r5, 0(r0)
		itcm_write(15, x"F000");  -- done
		report "ITCM programmed (16 instructions)";

		-- (DTCM left uninitialized - the test program doesn't read it
		--  before storing into M[0].)

		---------------------------------------------------------------
		-- 3. Release reset + hand control over to the CPU
		--    rst, TBactive, ena all change on the same falling edge so
		--    the next rising edge starts the CPU cleanly at PC=0.
		---------------------------------------------------------------
		wait until falling_edge(clk);
		rst      <= '0';
		TBactive <= '0';
		ena      <= '1';
		report "CPU released - waiting for 'done' pulse...";

		---------------------------------------------------------------
		-- 4. Wait for 'done' (or timeout)
		---------------------------------------------------------------
		wait until done = '1' for TIMEOUT_NS;

		if done /= '1' then
			report "FAIL: 'done' pulse never asserted (timeout)" severity error;
		else
			report "'done' detected - halting CPU";
		end if;

		-- Park ena='0' so the FSM stops.
		ena <= '0';
		wait until falling_edge(clk);

		---------------------------------------------------------------
		-- 5. Read DTCM via TB port and verify M[0] = 0x000C
		---------------------------------------------------------------
		TBactive <= '1';
		DTCM_tb_addr_out <= (others => '0');
		wait until rising_edge(clk);   -- dataMem has registered read
		wait until rising_edge(clk);   -- safe settle
		wait until falling_edge(clk);

		assert DTCM_tb_out = x"000C"
			report "FAIL: M[0] should be 0x000C after Top-level run"
			severity error;

		if DTCM_tb_out = x"000C" then
			report "PASS: M[0] = 0x000C  (Top integration verified)";
		end if;

		report "=== Simulation complete ===";
		sim_done <= true;
		wait;
	end process;

end sim;
