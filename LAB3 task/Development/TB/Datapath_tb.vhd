library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use work.aux_package.all;
------------------------------------------------------------------------
-- Datapath_tb.vhd
--
-- Standalone UNIT TEST for the SRMC Datapath.
--
-- This testbench is intentionally self-contained: NO external files are
-- read or written. The TB plays the role of the Control unit by
-- manually driving every datapath control signal through the exact
-- micro-sequence each instruction would generate, and uses assertions
-- to check the result.
--
-- Test program (written inline into ITCM via the TB ports):
--    addr 0 : C105   mov r1, 0x05         -- R1 <- 5
--    addr 1 : C207   mov r2, 0x07         -- R2 <- 7
--    addr 2 : 0312   add r3, r1, r2       -- R3 <- 12 ; flags updated
--    addr 3 : 1421   sub r4, r2, r1       -- R4 <-  2 ; Cflag=1
--    addr 4 : E300   st  r3, 0(r0)        -- M[0] <- R3 = 12
--    addr 5 : D500   ld  r5, 0(r0)        -- R5  <- M[0] = 12
--
-- Sub-blocks exercised:
--   IR latch, PC increment, OPC decoder, sign-ext Imm1 & Imm2,
--   RF read mux (ra/rb/rc) and write mux (ra), REG-A, ALU add+sub
--   (incl. Cflag inversion for sub), REG-C + flag latch,
--   DTCM Address Register + DTCM write (CPU side),
--   DTCM read with registered output -> BUS -> RF.
------------------------------------------------------------------------
entity Datapath_tb is
end Datapath_tb;
------------------------------------------------------------------------
architecture sim of Datapath_tb is

	constant Dwidth	: integer := 16;
	constant MAwidth	: integer := 6;
	constant CLK_P	: time    := 20 ns;

	-- DUT signals -----------------------------------------------------
	signal clk, rst	: std_logic := '0';

	signal IRin, PCin, PCsel, Ain, Cin, FlagEn, Cout,
			 RFin, RFout, Imm1_in, Imm2_in,
			 DTCM_addr_in, DTCM_out, DTCM_wr : std_logic := '0';
	signal RFaddr_rd, RFaddr_wr : std_logic_vector(1 downto 0) := SEL_RA;
	signal ALUFN		: std_logic_vector(3 downto 0) := ALU_add;

	signal Cflag, Zflag, Nflag : std_logic;
	signal add_op, sub_op, and_op, or_op, xor_op,
			 jmp_op, jc_op, jnc_op, mov_op,
			 ld_op, st_op, done_op : std_logic;

	signal TBactive		: std_logic := '1';
	signal ITCM_tb_wr		: std_logic := '0';
	signal ITCM_tb_addr_in: std_logic_vector(MAwidth-1 downto 0) := (others => '0');
	signal ITCM_tb_in		: std_logic_vector(Dwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_wr		: std_logic := '0';
	signal DTCM_tb_addr_in: std_logic_vector(MAwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_addr_out:std_logic_vector(MAwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_in		: std_logic_vector(Dwidth-1 downto 0) := (others => '0');
	signal DTCM_tb_out	: std_logic_vector(Dwidth-1 downto 0);

	signal sim_done : boolean := false;

begin
	------------------------------------------------------------------
	-- DUT instantiation
	------------------------------------------------------------------
	U_DUT : Datapath
		generic map(Dwidth => Dwidth, RFAwidth => 4,
						MAwidth => MAwidth, Mdept => 64)
		port map(
			clk => clk, rst => rst,
			IRin => IRin, PCin => PCin, PCsel => PCsel,
			Ain => Ain, Cin => Cin, FlagEn => FlagEn, Cout => Cout,
			RFin => RFin, RFout => RFout,
			RFaddr_rd => RFaddr_rd, RFaddr_wr => RFaddr_wr,
			Imm1_in => Imm1_in, Imm2_in => Imm2_in,
			DTCM_addr_in => DTCM_addr_in, DTCM_out => DTCM_out,
			DTCM_wr => DTCM_wr, ALUFN => ALUFN,
			Cflag => Cflag, Zflag => Zflag, Nflag => Nflag,
			add_op => add_op, sub_op => sub_op, and_op => and_op,
			or_op  => or_op,  xor_op => xor_op,
			jmp_op => jmp_op, jc_op => jc_op, jnc_op => jnc_op,
			mov_op => mov_op, ld_op => ld_op, st_op => st_op,
			done_op => done_op,
			TBactive => TBactive,
			ITCM_tb_wr => ITCM_tb_wr,
			ITCM_tb_addr_in => ITCM_tb_addr_in,
			ITCM_tb_in => ITCM_tb_in,
			DTCM_tb_wr => DTCM_tb_wr,
			DTCM_tb_addr_in => DTCM_tb_addr_in,
			DTCM_tb_addr_out => DTCM_tb_addr_out,
			DTCM_tb_in => DTCM_tb_in,
			DTCM_tb_out => DTCM_tb_out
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

		-- Clear every control signal to its inactive default.
		procedure clr_ctrl is
		begin
			IRin <= '0'; PCin <= '0'; PCsel <= '0';
			Ain <= '0'; Cin <= '0'; FlagEn <= '0'; Cout <= '0';
			RFin <= '0'; RFout <= '0';
			Imm1_in <= '0'; Imm2_in <= '0';
			DTCM_addr_in <= '0'; DTCM_out <= '0'; DTCM_wr <= '0';
			ALUFN <= ALU_add;
			RFaddr_rd <= SEL_RA; RFaddr_wr <= SEL_RA;
		end procedure;

		-- Write one word to ITCM via the TB ports (one clock cycle).
		procedure itcm_write(addr : integer; word : std_logic_vector(15 downto 0)) is
		begin
			ITCM_tb_addr_in <= conv_std_logic_vector(addr, MAwidth);
			ITCM_tb_in      <= word;
			ITCM_tb_wr      <= '1';
			wait until rising_edge(clk);
			ITCM_tb_wr      <= '0';
		end procedure;

		-- Run a FETCH micro-cycle: latch IR from ITCM[PC]; PC <- PC+1.
		procedure fetch_step is
		begin
			clr_ctrl;
			IRin <= '1'; PCin <= '1'; PCsel <= '0';
			wait until rising_edge(clk);
			clr_ctrl;
			wait until falling_edge(clk);
		end procedure;

		-- Single-cycle step for mov: drive Imm1 -> bus -> RF[ra].
		procedure mov_dec1 is
		begin
			clr_ctrl;
			Imm1_in <= '1'; RFin <= '1'; RFaddr_wr <= SEL_RA;
			wait until rising_edge(clk);
			clr_ctrl;
			wait until falling_edge(clk);
		end procedure;

		-- R-type DEC1: RF[rb] -> bus -> REG-A.
		procedure r_dec1 is
		begin
			clr_ctrl;
			RFout <= '1'; RFaddr_rd <= SEL_RB; Ain <= '1';
			wait until rising_edge(clk);
			clr_ctrl;
			wait until falling_edge(clk);
		end procedure;

		-- R-type DEC2_EX: RF[rc] -> bus, ALU runs, REG-C latches result + flags.
		procedure r_dec2_ex(fn : std_logic_vector(3 downto 0)) is
		begin
			clr_ctrl;
			RFout <= '1'; RFaddr_rd <= SEL_RC;
			ALUFN <= fn; Cin <= '1'; FlagEn <= '1';
			wait until rising_edge(clk);
			clr_ctrl;
			wait until falling_edge(clk);
		end procedure;

		-- WB: REG-C -> bus -> RF[ra].
		procedure r_wb is
		begin
			clr_ctrl;
			Cout <= '1'; RFin <= '1'; RFaddr_wr <= SEL_RA;
			wait until rising_edge(clk);
			clr_ctrl;
			wait until falling_edge(clk);
		end procedure;

	begin
		---------------------------------------------------------------
		-- 1. RESET
		---------------------------------------------------------------
		clr_ctrl;
		TBactive <= '1';
		rst <= '1';
		wait for 3*CLK_P;
		wait until falling_edge(clk);
		rst <= '0';
		report "=== reset released ===";

		---------------------------------------------------------------
		-- 2. Write our 6-instruction test program into ITCM
		---------------------------------------------------------------
		itcm_write(0, x"C105");  -- mov r1, 0x05
		itcm_write(1, x"C207");  -- mov r2, 0x07
		itcm_write(2, x"0312");  -- add r3, r1, r2
		itcm_write(3, x"1421");  -- sub r4, r2, r1
		itcm_write(4, x"E300");  -- st  r3, 0(r0)
		itcm_write(5, x"D500");  -- ld  r5, 0(r0)
		itcm_write(6, x"1612");  -- sub r6, r1, r2   (5-7 = FFFE: borrow)
		itcm_write(7, x"1711");  -- sub r7, r1, r1   (5-5 = 0000: zero)
		itcm_write(8, x"4812");  -- xor r8, r1, r2   (5^7 = 0002: logical)
		report "ITCM programmed (9 instructions)";

		---------------------------------------------------------------
		-- 3. Switch to CPU mode and execute
		---------------------------------------------------------------
		TBactive <= '0';
		wait until falling_edge(clk);

		-- ---- mov r1, 5 ------------------------------------------
		fetch_step;
		mov_dec1;
		report "executed: mov r1, 5";

		-- ---- mov r2, 7 ------------------------------------------
		fetch_step;
		mov_dec1;
		report "executed: mov r2, 7";

		-- ---- add r3, r1, r2 -------------------------------------
		fetch_step;
		r_dec1;
		r_dec2_ex(ALU_add);
		r_wb;
		report "executed: add r3, r1, r2 (expect R3=12, C=0 Z=0 N=0)";
		assert Cflag = '0' report "FAIL: add Cflag should be 0" severity error;
		assert Zflag = '0' report "FAIL: add Zflag should be 0" severity error;
		assert Nflag = '0' report "FAIL: add Nflag should be 0" severity error;

		-- ---- sub r4, r2, r1 -------------------------------------
		fetch_step;
		r_dec1;
		r_dec2_ex(ALU_sub);
		r_wb;
		report "executed: sub r4, r2, r1 (expect R4=2, C=1 Z=0 N=0)";
		assert Cflag = '1' report "FAIL: sub Cflag should be 1 (A>=B)" severity error;
		assert Zflag = '0' report "FAIL: sub Zflag should be 0" severity error;
		assert Nflag = '0' report "FAIL: sub Nflag should be 0" severity error;

		-- ---- st r3, 0(r0)   -> M[0] = R3 = 12 -------------------
		-- I-type micro-sequence:
		--   FETCH
		--   DEC1     : RF[rb=r0]=0 -> REG-A
		--   I_DEC2   : Imm2=0 -> bus, ALU add, REG-C <- 0+0 = 0  (EA)
		--   I_AG     : Cout=1 -> bus = EA, DTCM_addr_in=1 latches AR <- 0
		--   I_WB_MW  : RFout=1, SEL_RA -> bus = R3, DTCM_wr=1 writes M[0]
		fetch_step;
		-- DEC1: load R0 into REG-A
		clr_ctrl; RFout <= '1'; RFaddr_rd <= SEL_RB; Ain <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		-- I_DEC2: Imm2 -> bus, ALU add, latch REG-C
		clr_ctrl; Imm2_in <= '1'; ALUFN <= ALU_add; Cin <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		-- I_AG: REG-C -> bus, latch AR
		clr_ctrl; Cout <= '1'; DTCM_addr_in <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		-- I_WB_MW (st): RF[ra=r3] -> bus, DTCM_wr=1
		clr_ctrl; RFout <= '1'; RFaddr_rd <= SEL_RA; DTCM_wr <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		report "executed: st r3,0(r0) -> M[0]=12";

		-- ---- ld r5, 0(r0)   -> R5 = M[0] = 12 -------------------
		--   FETCH
		--   DEC1   : RF[rb=r0] -> REG-A
		--   I_DEC2 : Imm2=0 -> bus, ALU add, REG-C <- 0
		--   I_AG   : Cout=1 -> bus, AR <- 0  (and dataMem starts read)
		--   I_LD_WAIT : extra cycle so dataMem's registered output catches up
		--   I_WB_MW (ld): DTCM_out=1 -> bus -> RF[r5]
		fetch_step;
		clr_ctrl; RFout <= '1'; RFaddr_rd <= SEL_RB; Ain <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		clr_ctrl; Imm2_in <= '1'; ALUFN <= ALU_add; Cin <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		clr_ctrl; Cout <= '1'; DTCM_addr_in <= '1';
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		-- wait state: dataMem registered output needs one more edge
		clr_ctrl;
		wait until rising_edge(clk);
		wait until falling_edge(clk);
		-- writeback
		clr_ctrl; DTCM_out <= '1'; RFin <= '1'; RFaddr_wr <= SEL_RA;
		wait until rising_edge(clk); clr_ctrl;
		wait until falling_edge(clk);
		report "executed: ld r5,0(r0) -> R5=12";

		-- ---- sub r6, r1, r2  (5-7 -> 0xFFFE, BORROW path) -------
		-- This is the *other* Cflag direction we never tested before.
		fetch_step;
		r_dec1;
		r_dec2_ex(ALU_sub);
		r_wb;
		report "executed: sub r6,r1,r2 (expect R6=FFFE, C=0 borrow, N=1, Z=0)";
		assert Cflag = '0' report "FAIL: sub-borrow Cflag should be 0" severity error;
		assert Zflag = '0' report "FAIL: sub-borrow Zflag should be 0" severity error;
		assert Nflag = '1' report "FAIL: sub-borrow Nflag should be 1" severity error;

		-- ---- sub r7, r1, r1  (5-5 = 0, ZERO flag path) ---------
		fetch_step;
		r_dec1;
		r_dec2_ex(ALU_sub);
		r_wb;
		report "executed: sub r7,r1,r1 (expect R7=0000, Z=1, C=1, N=0)";
		assert Cflag = '1' report "FAIL: sub-equal Cflag should be 1" severity error;
		assert Zflag = '1' report "FAIL: sub-equal Zflag should be 1" severity error;
		assert Nflag = '0' report "FAIL: sub-equal Nflag should be 0" severity error;

		-- ---- xor r8, r1, r2  (5^7 = 2, logical-op smoke test) --
		fetch_step;
		r_dec1;
		r_dec2_ex(ALU_xor);
		r_wb;
		report "executed: xor r8,r1,r2 (expect R8=0002, all flags 0)";
		assert Cflag = '0' report "FAIL: xor Cflag should be 0" severity error;
		assert Zflag = '0' report "FAIL: xor Zflag should be 0" severity error;
		assert Nflag = '0' report "FAIL: xor Nflag should be 0" severity error;

		---------------------------------------------------------------
		-- 4. Read back M[0] via DTCM_tb_addr_out and assert = 12
		---------------------------------------------------------------
		TBactive <= '1';
		DTCM_tb_addr_out <= (others => '0');
		wait until rising_edge(clk);   -- dataMem registers output
		wait until rising_edge(clk);   -- safe settle
		wait until falling_edge(clk);
		assert DTCM_tb_out = x"000C"
			report "FAIL: M[0] should be 0x000C (12) after st"
			severity error;
		report "DTCM M[0] readback OK (= 0x000C)";

		report "=== Simulation complete ===";
		sim_done <= true;
		wait;
	end process;

end sim;
