library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use std.textio.all;
use ieee.std_logic_textio.all;
use work.aux_package.all;
------------------------------------------------------------------------
-- Top_app_tb.vhd
--
-- FILE-BASED integration TB for running the SW-QA applications
-- (Ex1..Ex6) on the SRMC DUT (= Top = Control + Datapath).
--
-- Per spec section 4:
--   * Two input files :  ITCMinit.txt  (program), DTCMinit.txt  (data init)
--   * One output file :  DTCMcontent.txt  (data dump after 'done')
--
-- The TB:
--   1. Holds rst='1' through init (so the FSM-driven IRin/PCin can't
--      corrupt PC/IR during the load loop).
--   2. Reads ITCMinit.txt line-by-line (4-digit hex per line) and
--      writes each word into ITCM via the TB-access ports.
--   3. Reads DTCMinit.txt similarly into DTCM.
--   4. Releases rst, sets TBactive='0', sets ena='1'.
--   5. Waits for the 'done' pulse from Control (with a timeout).
--   6. Sweeps DTCM with DTCM_tb_addr_out and writes each word to
--      DTCMcontent.txt -- this is the file you diff against the
--      provided golden DTCMcontent.txt in SW-QA/ExN/output/.
--
-- To switch between Ex1, Ex2, ... just place the right two .txt files
-- in the ModelSim working directory (or change FILE constants below).
------------------------------------------------------------------------
entity Top_app_tb is
end Top_app_tb;
------------------------------------------------------------------------
architecture sim of Top_app_tb is

	constant Dwidth      : integer := 16;
	constant MAwidth     : integer := 6;
	constant DEPT        : integer := 64;
	constant CLK_P       : time    := 20 ns;
	constant TIMEOUT_NS  : time    := 200 us;  -- generous

	-- File names (relative to ModelSim working dir = SIM folder)
	constant ITCM_FILE   : string := "ITCMinit.txt";
	constant DTCM_FILE   : string := "DTCMinit.txt";
	constant DUMP_FILE   : string := "DTCMcontent.txt";

	-- Top ports
	signal clk, rst, ena : std_logic := '0';
	signal done          : std_logic;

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
	-- DUT
	------------------------------------------------------------------
	U_DUT : Top
		generic map(Dwidth => Dwidth, RFAwidth => 4,
						MAwidth => MAwidth, Mdept => DEPT)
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
		file f_in   : text;
		file f_out  : text;
		variable L      : line;
		variable hex_v  : std_logic_vector(Dwidth-1 downto 0);
		variable addr       : integer;
		variable dtcm_words : integer;
		variable status : file_open_status;
	begin
		---------------------------------------------------------------
		-- 1. RESET phase  (CPU halted, TB owns memories, rst held)
		---------------------------------------------------------------
		TBactive <= '1';
		ena      <= '0';
		rst      <= '1';
		wait for 3*CLK_P;

		---------------------------------------------------------------
		-- 2. Load ITCM from ITCMinit.txt
		---------------------------------------------------------------
		file_open(status, f_in, ITCM_FILE, read_mode);
		assert status = open_ok
			report "Cannot open " & ITCM_FILE & " -- copy it from SW-QA/ExN/bin/ into the SIM folder"
			severity failure;

		addr := 0;
		while not endfile(f_in) and addr < DEPT loop
			readline(f_in, L);
			-- skip blank lines
			if L'length > 0 then
				hread(L, hex_v);
				ITCM_tb_addr_in <= conv_std_logic_vector(addr, MAwidth);
				ITCM_tb_in      <= hex_v;
				ITCM_tb_wr      <= '1';
				wait until rising_edge(clk);
				addr := addr + 1;
			end if;
		end loop;
		ITCM_tb_wr <= '0';
		file_close(f_in);
		report "ITCM loaded (" & integer'image(addr) & " words from " & ITCM_FILE & ")";

		---------------------------------------------------------------
		-- 3. Load DTCM from DTCMinit.txt
		---------------------------------------------------------------
		file_open(status, f_in, DTCM_FILE, read_mode);
		assert status = open_ok
			report "Cannot open " & DTCM_FILE severity failure;

		addr := 0;
		while not endfile(f_in) and addr < DEPT loop
			readline(f_in, L);
			if L'length > 0 then
				hread(L, hex_v);
				DTCM_tb_addr_in <= conv_std_logic_vector(addr, MAwidth);
				DTCM_tb_in      <= hex_v;
				DTCM_tb_wr      <= '1';
				wait until rising_edge(clk);
				addr := addr + 1;
			end if;
		end loop;
		DTCM_tb_wr <= '0';
		file_close(f_in);
		dtcm_words := addr;
		report "DTCM loaded (" & integer'image(addr) & " words from " & DTCM_FILE & ")";

		---------------------------------------------------------------
		-- 4. Release reset and start the CPU
		---------------------------------------------------------------
		wait until falling_edge(clk);
		rst      <= '0';
		TBactive <= '0';
		ena      <= '1';
		report "CPU released -- waiting for 'done' pulse...";

		---------------------------------------------------------------
		-- 5. Wait for done pulse
		---------------------------------------------------------------
		wait until done = '1' for TIMEOUT_NS;

		if done /= '1' then
			report "FAIL: 'done' never asserted within " & time'image(TIMEOUT_NS)
				severity error;
			sim_done <= true;
			wait;
		end if;
		report "'done' detected -- freezing CPU";

		ena <= '0';
		wait until falling_edge(clk);

		---------------------------------------------------------------
		-- 6. Sweep DTCM and write DTCMcontent.txt
		---------------------------------------------------------------
		TBactive <= '1';
		file_open(status, f_out, DUMP_FILE, write_mode);
		assert status = open_ok
			report "Cannot open " & DUMP_FILE & " for writing"
			severity failure;

		for i in 0 to dtcm_words-1 loop
			DTCM_tb_addr_out <= conv_std_logic_vector(i, MAwidth);
			-- dataMem registered read: address-in this cycle, data-out
			-- valid at the NEXT rising edge.
			wait until rising_edge(clk);
			wait until rising_edge(clk);
			hwrite(L, DTCM_tb_out);
			writeline(f_out, L);
		end loop;
		file_close(f_out);

		report DUMP_FILE & " written (" & integer'image(DEPT) & " words). "
			& "Diff it against SW-QA/ExN/output/DTCMcontent.txt to verify.";

		report "=== Simulation complete ===";
		sim_done <= true;
		wait;
	end process;

end sim;
