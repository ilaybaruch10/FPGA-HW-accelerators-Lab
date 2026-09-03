library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use work.aux_package.all;
--------------------------------------------------------------
-- Integration testbench for the SRMC DUT (Top = Control + Datapath).
--
-- The TB drives clk/rst/ena, programs ITCM (and optionally DTCM)
-- via the TB-access ports, releases the CPU, waits for the 'done'
-- pulse, then reads DTCM[0] to verify the result.
--
-- Inline program covers mov, R-type add/sub/and/or/xor (both Cflag
-- directions and an Nflag=1 result), jc taken and not-taken,
-- st, ld, and done. End-of-run check: M[0] = 0x000C.
--------------------------------------------------------------
entity Top_tb is
end Top_tb;
--------------------------------------------------------------
architecture sim of Top_tb is

	constant Dwidth	: integer := 16;
	constant MAwidth	: integer := 6;
	constant CLK_P	: time    := 20 ns;
	constant TIMEOUT_NS : time := 50 us;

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
	-- DUT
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

	-- Clock
	clk_proc: process
	begin
		while not sim_done loop
			clk <= '0'; wait for CLK_P/2;
			clk <= '1'; wait for CLK_P/2;
		end loop;
		wait;
	end process;

	-- Stimulus
	stim: process

		-- Write one word into ITCM via the TB ports (one clock).
		procedure itcm_write(addr : integer; word : std_logic_vector(15 downto 0)) is
		begin
			ITCM_tb_addr_in <= conv_std_logic_vector(addr, MAwidth);
			ITCM_tb_in      <= word;
			ITCM_tb_wr      <= '1';
			wait until rising_edge(clk);
			ITCM_tb_wr      <= '0';
		end procedure;

	begin
		-- Phase 1: reset.  rst must stay asserted throughout ITCM
		-- programming.  In S_FETCH the FSM drives IRin=1, PCin=1,
		-- which would otherwise corrupt IR/PC on every clock while
		-- the TB is loading code.
		TBactive <= '1';
		ena      <= '0';
		rst      <= '1';
		wait for 3*CLK_P;

		-- Phase 2: load the test program into ITCM.
		itcm_write( 0, x"C105");  -- mov r1, 5
		itcm_write( 1, x"C207");  -- mov r2, 7
		itcm_write( 2, x"0312");  -- add r3, r1, r2
		itcm_write( 3, x"1421");  -- sub r4, r2, r1
		itcm_write( 4, x"8002");  -- jc +2 (taken)
		itcm_write( 5, x"C5FF");  -- mov r5, 0xFF (skipped)
		itcm_write( 6, x"C6FF");  -- mov r6, 0xFF (skipped)
		itcm_write( 7, x"C7FF");  -- mov r7, 0xFF (skipped)
		itcm_write( 8, x"2812");  -- and r8, r1, r2
		itcm_write( 9, x"3912");  -- or  r9, r1, r2
		itcm_write(10, x"4A12");  -- xor r10, r1, r2
		itcm_write(11, x"1B12");  -- sub r11, r1, r2  (borrow, N=1)
		itcm_write(12, x"8001");  -- jc +1 (not taken)
		itcm_write(13, x"E300");  -- st  r3, 0(r0)
		itcm_write(14, x"D500");  -- ld  r5, 0(r0)
		itcm_write(15, x"F000");  -- done
		report "ITCM programmed (16 instructions)";

		-- DTCM is left uninitialized: the program writes M[0] before reading it.

		-- Phase 3: release reset and hand the memories to the CPU.
		-- All three signals change on the same falling edge so the
		-- next rising edge starts the CPU cleanly at PC=0.
		wait until falling_edge(clk);
		rst      <= '0';
		TBactive <= '0';
		ena      <= '1';
		report "CPU released - waiting for 'done' pulse...";

		-- Phase 4: wait for the done pulse (or time out).
		wait until done = '1' for TIMEOUT_NS;

		if done /= '1' then
			report "FAIL: 'done' pulse never asserted (timeout)" severity error;
		else
			report "'done' detected - halting CPU";
		end if;

		-- Halt the CPU before taking over the memories.
		ena <= '0';
		wait until falling_edge(clk);

		-- Phase 5: read DTCM[0] and verify the expected result.
		TBactive <= '1';
		DTCM_tb_addr_out <= (others => '0');
		wait until rising_edge(clk);   -- dataMem read register
		wait until rising_edge(clk);   -- settle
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
