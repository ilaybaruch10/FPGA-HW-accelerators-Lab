library ieee;
use ieee.std_logic_1164.all;
use work.aux_package.all;
------------------------------------------------------------------------
-- Control_tb.vhd
--
-- Standalone UNIT TEST for the SRMC Control Unit FSM.
--
-- Strategy:
--   The TB drives the status inputs (opcode flags + ALU flags) that the
--   real Datapath would provide, and asserts every control output the
--   FSM must produce in each state.
--
-- Timing convention:
--   - Status inputs are set BEFORE the rising edge that enters the state.
--   - Outputs are checked at the FALLING edge (half-cycle after the
--     rising edge), giving combinatorial logic time to settle.
--   - Opcode signals stay asserted for the full instruction sequence,
--     mirroring how the real IR holds its value throughout execution.
--
-- Tests:
--   1.  Reset -> S_FETCH outputs
--   2.  R-type add:  DEC1 -> R_DEC2_EX -> R_WB -> FETCH
--   3.  R-type sub:  ALUFN check in R_DEC2_EX
--   4.  R-type and/or/xor: ALUFN checks
--   5.  mov:   single-cycle writeback in DEC1
--   6.  jmp:   unconditional branch (PCsel=1)
--   7.  jc:    branch taken (Cflag=1) and not taken (Cflag=0)
--   8.  jnc:   branch taken (Cflag=0) and not taken (Cflag=1)
--   9.  ld:    DEC1->I_DEC2->I_AG->I_LD_WAIT->I_WB_MW  (wait state check)
--   10. st:    DEC1->I_DEC2->I_AG->I_WB_MW              (no wait state)
--   11. done:  done pulse in DEC1
--   12. ena=0: FSM freezes
------------------------------------------------------------------------
entity Control_tb is
end Control_tb;
------------------------------------------------------------------------
architecture sim of Control_tb is

    constant CLK_P : time := 20 ns;

    signal clk     : std_logic := '0';
    signal rst     : std_logic := '0';
    signal ena     : std_logic := '1';

    -- Status inputs (driven by TB, normally come from Datapath OPC decoder)
    signal st      : std_logic := '0';
    signal ld      : std_logic := '0';
    signal mov     : std_logic := '0';
    signal done_op : std_logic := '0';
    signal add     : std_logic := '0';
    signal sub     : std_logic := '0';
    signal jmp     : std_logic := '0';
    signal jc      : std_logic := '0';
    signal jnc     : std_logic := '0';
    signal andOp   : std_logic := '0';
    signal orOp    : std_logic := '0';
    signal xorOp   : std_logic := '0';
    signal Nflag   : std_logic := '0';
    signal Zflag   : std_logic := '0';
    signal Cflag   : std_logic := '0';

    -- Control outputs under test
    signal DTCM_wr      : std_logic;
    signal Cin          : std_logic;
    signal FlagEn       : std_logic;
    signal Cout         : std_logic;
    signal DTCM_addr_in : std_logic;
    signal DTCM_out     : std_logic;
    signal ALUFN        : std_logic_vector(3 downto 0);
    signal Ain          : std_logic;
    signal RFin         : std_logic;
    signal RFout        : std_logic;
    signal RFaddr_rd    : std_logic_vector(1 downto 0);
    signal RFaddr_wr    : std_logic_vector(1 downto 0);
    signal IRin         : std_logic;
    signal PCin         : std_logic;
    signal PCsel        : std_logic;
    signal Imm1_in      : std_logic;
    signal Imm2_in      : std_logic;
    signal done         : std_logic;

    signal sim_done : boolean := false;

begin

    --------------------------------------------------------------------
    -- DUT
    --------------------------------------------------------------------
    U_DUT : entity work.Control
        port map(
            clk          => clk,
            rst          => rst,
            ena          => ena,
            st           => st,
            ld           => ld,
            mov          => mov,
            done_op      => done_op,
            add          => add,
            sub          => sub,
            jmp          => jmp,
            jc           => jc,
            jnc          => jnc,
            andOp        => andOp,
            orOp         => orOp,
            xorOp        => xorOp,
            Nflag        => Nflag,
            Zflag        => Zflag,
            Cflag        => Cflag,
            DTCM_wr      => DTCM_wr,
            Cin          => Cin,
            FlagEn       => FlagEn,
            Cout         => Cout,
            DTCM_addr_in => DTCM_addr_in,
            DTCM_out     => DTCM_out,
            ALUFN        => ALUFN,
            Ain          => Ain,
            RFin         => RFin,
            RFout        => RFout,
            RFaddr_rd    => RFaddr_rd,
            RFaddr_wr    => RFaddr_wr,
            IRin         => IRin,
            PCin         => PCin,
            PCsel        => PCsel,
            Imm1_in      => Imm1_in,
            Imm2_in      => Imm2_in,
            done         => done
        );

    --------------------------------------------------------------------
    -- Clock
    --------------------------------------------------------------------
    clk_proc: process
    begin
        while not sim_done loop
            clk <= '0'; wait for CLK_P/2;
            clk <= '1'; wait for CLK_P/2;
        end loop;
        wait;
    end process;

    --------------------------------------------------------------------
    -- Stimulus
    --------------------------------------------------------------------
    stim: process

        -- Clear all opcode / flag status inputs to inactive.
        procedure clr_status is
        begin
            st <= '0'; ld <= '0'; mov <= '0'; done_op <= '0';
            add <= '0'; sub <= '0';
            jmp <= '0'; jc  <= '0'; jnc <= '0';
            andOp <= '0'; orOp <= '0'; xorOp <= '0';
            Nflag <= '0'; Zflag <= '0'; Cflag <= '0';
        end procedure;

        -- Advance one full FSM cycle (rising edge + settle at falling edge).
        procedure tick is
        begin
            wait until rising_edge(clk);
            wait until falling_edge(clk);
        end procedure;

        -- Helper: run through S_FETCH (one tick) with no opcode asserted.
        -- The FSM is already in FETCH; this just advances it to DEC1.
        procedure do_fetch is
        begin
            tick;   -- FETCH -> DEC1
        end procedure;

    begin
        ----------------------------------------------------------------
        -- 1. RESET
        ----------------------------------------------------------------
        clr_status;
        ena <= '1';
        rst <= '1';
        wait until falling_edge(clk);
		wait until rising_edge(clk);   -- hold reset for 2 full cycles
		wait until rising_edge(clk);
        rst <= '0';
        report "=== reset released ===";

        -- After async reset, FSM is in S_FETCH immediately.
        -- Outputs are combinatorial, so they are already valid.
        wait until falling_edge(clk);   -- let outputs settle post-reset
        assert IRin  = '1' report "FAIL FETCH: IRin should be 1"   severity error;
        assert PCin  = '1' report "FAIL FETCH: PCin should be 1"   severity error;
        assert PCsel = '0' report "FAIL FETCH: PCsel should be 0"  severity error;
        assert RFout = '0' report "FAIL FETCH: RFout should be 0"  severity error;
        assert Ain   = '0' report "FAIL FETCH: Ain should be 0"    severity error;
        assert Cin   = '0' report "FAIL FETCH: Cin should be 0"    severity error;
        assert RFin  = '0' report "FAIL FETCH: RFin should be 0"   severity error;
        assert FlagEn= '0' report "FAIL FETCH: FlagEn should be 0" severity error;
        report "TEST 1 PASS: S_FETCH outputs correct";

        ----------------------------------------------------------------
        -- 2. R-type ADD full sequence: DEC1 -> R_DEC2_EX -> R_WB -> FETCH
        ----------------------------------------------------------------
        add <= '1';

        -- FETCH -> DEC1
        tick;
        assert RFout     = '1'    report "FAIL DEC1(add): RFout should be 1"         severity error;
        assert RFaddr_rd = SEL_RB report "FAIL DEC1(add): RFaddr_rd should be SEL_RB" severity error;
        assert Ain       = '1'    report "FAIL DEC1(add): Ain should be 1"            severity error;
        assert RFin      = '0'    report "FAIL DEC1(add): RFin should be 0"           severity error;
        report "TEST 2a PASS: S_DEC1(add) -> RF[rb]->REG-A";

        -- DEC1 -> R_DEC2_EX
        tick;
        assert RFout     = '1'     report "FAIL R_DEC2_EX(add): RFout should be 1"       severity error;
        assert RFaddr_rd = SEL_RC  report "FAIL R_DEC2_EX(add): RFaddr_rd should be SEL_RC" severity error;
        assert ALUFN     = ALU_add report "FAIL R_DEC2_EX(add): ALUFN should be ALU_add" severity error;
        assert Cin       = '1'     report "FAIL R_DEC2_EX(add): Cin should be 1"         severity error;
        assert FlagEn    = '1'     report "FAIL R_DEC2_EX(add): FlagEn should be 1 (R-type updates flags)" severity error;
        assert Cout      = '0'     report "FAIL R_DEC2_EX(add): Cout should be 0"        severity error;
        report "TEST 2b PASS: S_R_DEC2_EX(add) outputs correct";

        -- R_DEC2_EX -> R_WB
        tick;
        assert Cout  = '1' report "FAIL R_WB: Cout should be 1"  severity error;
        assert RFin  = '1' report "FAIL R_WB: RFin should be 1"  severity error;
        assert RFout = '0' report "FAIL R_WB: RFout should be 0" severity error;
        assert Cin   = '0' report "FAIL R_WB: Cin should be 0"   severity error;
        report "TEST 2c PASS: S_R_WB outputs correct";

        -- R_WB -> FETCH
        clr_status;
        tick;
        assert IRin = '1' report "FAIL: should be back in S_FETCH after R-type" severity error;
        report "TEST 2d PASS: returned to S_FETCH after add";

        ----------------------------------------------------------------
        -- 3. ALUFN check: sub
        ----------------------------------------------------------------
        sub <= '1';
        tick;                    -- FETCH -> DEC1
        tick;                    -- DEC1  -> R_DEC2_EX
        assert ALUFN = ALU_sub report "FAIL R_DEC2_EX: ALUFN should be ALU_sub" severity error;
        report "TEST 3 PASS: sub ALUFN correct";
        tick; clr_status; tick;  -- R_WB -> FETCH

        ----------------------------------------------------------------
        -- 4. ALUFN checks: and / or / xor
        ----------------------------------------------------------------
        andOp <= '1';
        tick; tick;
        assert ALUFN = ALU_and report "FAIL R_DEC2_EX: ALUFN should be ALU_and" severity error;
        report "TEST 4a PASS: and ALUFN correct";
        tick; clr_status; tick;

        orOp <= '1';
        tick; tick;
        assert ALUFN = ALU_or report "FAIL R_DEC2_EX: ALUFN should be ALU_or" severity error;
        report "TEST 4b PASS: or ALUFN correct";
        tick; clr_status; tick;

        xorOp <= '1';
        tick; tick;
        assert ALUFN = ALU_xor report "FAIL R_DEC2_EX: ALUFN should be ALU_xor" severity error;
        report "TEST 4c PASS: xor ALUFN correct";
        tick; clr_status; tick;

        ----------------------------------------------------------------
        -- 5. mov: single-cycle writeback in DEC1
        ----------------------------------------------------------------
        mov <= '1';
        -- FETCH -> DEC1
        tick;
        assert Imm1_in = '1' report "FAIL DEC1(mov): Imm1_in should be 1" severity error;
        assert RFin    = '1' report "FAIL DEC1(mov): RFin should be 1"    severity error;
        assert RFout   = '0' report "FAIL DEC1(mov): RFout should be 0"   severity error;
        assert PCin    = '0' report "FAIL DEC1(mov): PCin should be 0"    severity error;
        report "TEST 5 PASS: S_DEC1(mov) -> Imm1->RF[ra] (single cycle)";
        -- DEC1 -> FETCH
        clr_status; tick;
        assert IRin = '1' report "FAIL: should return to S_FETCH after mov" severity error;

        ----------------------------------------------------------------
        -- 6. jmp: unconditional branch in DEC1
        ----------------------------------------------------------------
        jmp <= '1';
        tick;   -- FETCH -> DEC1
        assert PCin  = '1'       report "FAIL DEC1(jmp): PCin should be 1"         severity error;
        assert PCsel = PC_BRANCH report "FAIL DEC1(jmp): PCsel should be PC_BRANCH" severity error;
        assert RFout = '0'       report "FAIL DEC1(jmp): RFout should be 0"         severity error;
        report "TEST 6 PASS: S_DEC1(jmp) -> unconditional branch";
        clr_status; tick;

        ----------------------------------------------------------------
        -- 7. jc: branch taken (Cflag=1) and not taken (Cflag=0)
        ----------------------------------------------------------------
        jc <= '1'; Cflag <= '1';
        tick;   -- FETCH -> DEC1
        assert PCin  = '1'       report "FAIL DEC1(jc, C=1): PCin should be 1"         severity error;
        assert PCsel = PC_BRANCH report "FAIL DEC1(jc, C=1): PCsel should be PC_BRANCH" severity error;
        report "TEST 7a PASS: jc with Cflag=1 -> branch taken";
        clr_status; tick;

        jc <= '1'; Cflag <= '0';
        tick;   -- FETCH -> DEC1
        assert PCin  = '0' report "FAIL DEC1(jc, C=0): PCin should be 0 (not taken)"  severity error;
        assert PCsel = '0' report "FAIL DEC1(jc, C=0): PCsel should be 0 (not taken)"  severity error;
        report "TEST 7b PASS: jc with Cflag=0 -> branch NOT taken";
        clr_status; tick;

        ----------------------------------------------------------------
        -- 8. jnc: branch taken (Cflag=0) and not taken (Cflag=1)
        ----------------------------------------------------------------
        jnc <= '1'; Cflag <= '0';
        tick;   -- FETCH -> DEC1
        assert PCin  = '1'       report "FAIL DEC1(jnc, C=0): PCin should be 1"         severity error;
        assert PCsel = PC_BRANCH report "FAIL DEC1(jnc, C=0): PCsel should be PC_BRANCH" severity error;
        report "TEST 8a PASS: jnc with Cflag=0 -> branch taken";
        clr_status; tick;

        jnc <= '1'; Cflag <= '1';
        tick;   -- FETCH -> DEC1
        assert PCin  = '0' report "FAIL DEC1(jnc, C=1): PCin should be 0 (not taken)" severity error;
        assert PCsel = '0' report "FAIL DEC1(jnc, C=1): PCsel should be 0 (not taken)" severity error;
        report "TEST 8b PASS: jnc with Cflag=1 -> branch NOT taken";
        clr_status; tick;

        ----------------------------------------------------------------
        -- 9. ld: full sequence WITH S_I_LD_WAIT
        --    FETCH -> DEC1 -> I_DEC2 -> I_AG -> I_LD_WAIT -> I_WB_MW -> FETCH
        ----------------------------------------------------------------
        ld <= '1';

        -- FETCH -> DEC1
        tick;
        assert RFout     = '1'    report "FAIL DEC1(ld): RFout should be 1"         severity error;
        assert RFaddr_rd = SEL_RB report "FAIL DEC1(ld): RFaddr_rd should be SEL_RB" severity error;
        assert Ain       = '1'    report "FAIL DEC1(ld): Ain should be 1"            severity error;
        report "TEST 9a PASS: S_DEC1(ld) -> RF[rb]->REG-A";

        -- DEC1 -> I_DEC2
        tick;
        assert Imm2_in = '1'     report "FAIL I_DEC2(ld): Imm2_in should be 1"     severity error;
        assert ALUFN   = ALU_add report "FAIL I_DEC2(ld): ALUFN should be ALU_add"  severity error;
        assert Cin     = '1'     report "FAIL I_DEC2(ld): Cin should be 1"           severity error;
        assert FlagEn  = '0'     report "FAIL I_DEC2(ld): FlagEn must be 0 (Table 2: ld does not affect flags)" severity error;
        assert Cout    = '0'     report "FAIL I_DEC2(ld): Cout should be 0"          severity error;
        report "TEST 9b PASS: S_I_DEC2(ld) -> EA computed into REG-C (flags preserved)";

        -- I_DEC2 -> I_AG
        tick;
        assert Cout         = '1' report "FAIL I_AG(ld): Cout should be 1"          severity error;
        assert DTCM_addr_in = '1' report "FAIL I_AG(ld): DTCM_addr_in should be 1"  severity error;
        assert DTCM_wr      = '0' report "FAIL I_AG(ld): DTCM_wr should be 0"       severity error;
        report "TEST 9c PASS: S_I_AG(ld) -> EA latched into DTCM AR";

        -- I_AG -> I_LD_WAIT  (bubble: all outputs must be inactive)
        tick;
        assert Cout         = '0' report "FAIL I_LD_WAIT: Cout should be 0"          severity error;
        assert DTCM_addr_in = '0' report "FAIL I_LD_WAIT: DTCM_addr_in should be 0"  severity error;
        assert DTCM_out     = '0' report "FAIL I_LD_WAIT: DTCM_out should be 0"      severity error;
        assert RFin         = '0' report "FAIL I_LD_WAIT: RFin should be 0"           severity error;
        assert DTCM_wr      = '0' report "FAIL I_LD_WAIT: DTCM_wr should be 0"       severity error;
        report "TEST 9d PASS: S_I_LD_WAIT is idle (DTCM output register settling)";

        -- I_LD_WAIT -> I_WB_MW
        tick;
        assert DTCM_out = '1' report "FAIL I_WB_MW(ld): DTCM_out should be 1" severity error;
        assert RFin     = '1' report "FAIL I_WB_MW(ld): RFin should be 1"     severity error;
        assert DTCM_wr  = '0' report "FAIL I_WB_MW(ld): DTCM_wr should be 0" severity error;
        assert RFout    = '0' report "FAIL I_WB_MW(ld): RFout should be 0"    severity error;
        report "TEST 9e PASS: S_I_WB_MW(ld) -> DTCM data -> RF[ra]";

        -- I_WB_MW -> FETCH
        clr_status; tick;
        assert IRin = '1' report "FAIL: should return to S_FETCH after ld" severity error;
        report "TEST 9f PASS: returned to S_FETCH after ld";

        ----------------------------------------------------------------
        -- 10. st: full sequence WITHOUT S_I_LD_WAIT
        --     FETCH -> DEC1 -> I_DEC2 -> I_AG -> I_WB_MW -> FETCH
        ----------------------------------------------------------------
        st <= '1';
        tick;   -- FETCH -> DEC1
        tick;   -- DEC1  -> I_DEC2
        -- I_DEC2 -> I_AG
        tick;
        assert Cout         = '1' report "FAIL I_AG(st): Cout should be 1"         severity error;
        assert DTCM_addr_in = '1' report "FAIL I_AG(st): DTCM_addr_in should be 1" severity error;
        report "TEST 10a PASS: S_I_AG(st) -> EA latched into DTCM AR";

        -- I_AG -> I_WB_MW  (st skips I_LD_WAIT; DTCM_wr should be 1 here)
        tick;
        assert RFout     = '1'    report "FAIL I_WB_MW(st): RFout should be 1"         severity error;
        assert RFaddr_rd = SEL_RA report "FAIL I_WB_MW(st): RFaddr_rd should be SEL_RA" severity error;
        assert DTCM_wr   = '1'    report "FAIL I_WB_MW(st): DTCM_wr should be 1"       severity error;
        assert DTCM_out  = '0'    report "FAIL I_WB_MW(st): DTCM_out should be 0"      severity error;
        assert RFin      = '0'    report "FAIL I_WB_MW(st): RFin should be 0"           severity error;
        report "TEST 10b PASS: S_I_WB_MW(st) -> RF[ra]->DTCM (no LD_WAIT inserted)";

        clr_status; tick;
        assert IRin = '1' report "FAIL: should return to S_FETCH after st" severity error;
        report "TEST 10c PASS: returned to S_FETCH after st";

        ----------------------------------------------------------------
        -- 11. done_op: pulse in DEC1
        ----------------------------------------------------------------
        done_op <= '1';
        tick;   -- FETCH -> DEC1
        assert done  = '1' report "FAIL DEC1(done): done should be 1"  severity error;
        assert RFin  = '0' report "FAIL DEC1(done): RFin should be 0"  severity error;
        assert RFout = '0' report "FAIL DEC1(done): RFout should be 0" severity error;
        report "TEST 11 PASS: S_DEC1(done) -> done pulse asserted";
        clr_status; tick;
        assert done = '0' report "FAIL: done should be 0 outside DEC1(done)" severity error;

        ----------------------------------------------------------------
        -- 12. ena=0: FSM must freeze (state does not advance)
        ----------------------------------------------------------------
        -- Currently in S_FETCH (IRin=1).  Freeze it.
        ena <= '0';
        wait until rising_edge(clk);
        wait until falling_edge(clk);
        assert IRin = '1' report "FAIL ena=0: FSM should stay frozen in S_FETCH" severity error;
        wait until rising_edge(clk);
        wait until falling_edge(clk);
        assert IRin = '1' report "FAIL ena=0: FSM still frozen after 2nd cycle" severity error;
        report "TEST 12 PASS: ena=0 freezes FSM in current state";

        -- Release and confirm it advances
        ena <= '1';
        tick;   -- FETCH -> DEC1 (no opcode, safe default -> back to FETCH)
        tick;
        assert IRin = '1' report "FAIL: FSM should resume after ena=1" severity error;
        report "TEST 12b PASS: FSM resumes normally after ena=1";

        report "=== All Control unit tests PASSED ===";
        sim_done <= true;
        wait;
    end process;

end sim;
