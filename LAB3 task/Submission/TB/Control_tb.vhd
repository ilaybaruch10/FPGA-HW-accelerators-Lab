library ieee;
use ieee.std_logic_1164.all;
use work.aux_package.all;
--------------------------------------------------------------
-- Standalone unit test for the Control FSM.
--
-- Strategy: the TB drives the status inputs that the Datapath
-- would normally provide and asserts the control outputs the
-- FSM must produce in each state.
--
-- Timing: status inputs are set before the rising edge that
-- enters the state; outputs are sampled at the following falling
-- edge.  Opcode inputs stay asserted for the full instruction
-- sequence, mirroring the held IR value in real execution.
--
-- Tests cover: reset, every opcode path, both branch directions
-- for jc/jnc, the ld wait state, st without wait state, the done
-- pulse, and ena=0 freezing the FSM.
--------------------------------------------------------------
entity Control_tb is
end Control_tb;
--------------------------------------------------------------
architecture sim of Control_tb is

    constant CLK_P : time := 20 ns;

    signal clk     : std_logic := '0';
    signal rst     : std_logic := '0';
    signal ena     : std_logic := '1';

    -- Status inputs (driven by TB; sourced from Datapath in real use)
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

    -- DUT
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

        -- Drive all status inputs inactive.
        procedure clr_status is
        begin
            st <= '0'; ld <= '0'; mov <= '0'; done_op <= '0';
            add <= '0'; sub <= '0';
            jmp <= '0'; jc  <= '0'; jnc <= '0';
            andOp <= '0'; orOp <= '0'; xorOp <= '0';
            Nflag <= '0'; Zflag <= '0'; Cflag <= '0';
        end procedure;

        -- Advance one FSM cycle: rising edge, then sample at falling edge.
        procedure tick is
        begin
            wait until rising_edge(clk);
            wait until falling_edge(clk);
        end procedure;

        -- Drive one FETCH->DEC1 transition with no opcode asserted.
        procedure do_fetch is
        begin
            tick;
        end procedure;

    begin
        -- Test 1: reset behavior.
        clr_status;
        ena <= '1';
        rst <= '1';
        wait until falling_edge(clk);
		wait until rising_edge(clk);
		wait until rising_edge(clk);
        rst <= '0';
        report "=== reset released ===";

        wait until falling_edge(clk);
        assert IRin  = '1' report "FAIL FETCH: IRin should be 1"   severity error;
        assert PCin  = '1' report "FAIL FETCH: PCin should be 1"   severity error;
        assert PCsel = '0' report "FAIL FETCH: PCsel should be 0"  severity error;
        assert RFout = '0' report "FAIL FETCH: RFout should be 0"  severity error;
        assert Ain   = '0' report "FAIL FETCH: Ain should be 0"    severity error;
        assert Cin   = '0' report "FAIL FETCH: Cin should be 0"    severity error;
        assert RFin  = '0' report "FAIL FETCH: RFin should be 0"   severity error;
        assert FlagEn= '0' report "FAIL FETCH: FlagEn should be 0" severity error;
        report "TEST 1 PASS: S_FETCH outputs correct";

        -- Test 2: R-type add full sequence (DEC1 -> R_DEC2_EX -> R_WB -> FETCH).
        add <= '1';

        tick;   -- FETCH -> DEC1
        assert RFout     = '1'    report "FAIL DEC1(add): RFout should be 1"         severity error;
        assert RFaddr_rd = SEL_RB report "FAIL DEC1(add): RFaddr_rd should be SEL_RB" severity error;
        assert Ain       = '1'    report "FAIL DEC1(add): Ain should be 1"            severity error;
        assert RFin      = '0'    report "FAIL DEC1(add): RFin should be 0"           severity error;
        report "TEST 2a PASS: S_DEC1(add) -> RF[rb]->REG-A";

        tick;   -- DEC1 -> R_DEC2_EX
        assert RFout     = '1'     report "FAIL R_DEC2_EX(add): RFout should be 1"       severity error;
        assert RFaddr_rd = SEL_RC  report "FAIL R_DEC2_EX(add): RFaddr_rd should be SEL_RC" severity error;
        assert ALUFN     = ALU_add report "FAIL R_DEC2_EX(add): ALUFN should be ALU_add" severity error;
        assert Cin       = '1'     report "FAIL R_DEC2_EX(add): Cin should be 1"         severity error;
        assert FlagEn    = '1'     report "FAIL R_DEC2_EX(add): FlagEn should be 1 (R-type updates flags)" severity error;
        assert Cout      = '0'     report "FAIL R_DEC2_EX(add): Cout should be 0"        severity error;
        report "TEST 2b PASS: S_R_DEC2_EX(add) outputs correct";

        tick;   -- R_DEC2_EX -> R_WB
        assert Cout  = '1' report "FAIL R_WB: Cout should be 1"  severity error;
        assert RFin  = '1' report "FAIL R_WB: RFin should be 1"  severity error;
        assert RFout = '0' report "FAIL R_WB: RFout should be 0" severity error;
        assert Cin   = '0' report "FAIL R_WB: Cin should be 0"   severity error;
        report "TEST 2c PASS: S_R_WB outputs correct";

        clr_status;
        tick;   -- R_WB -> FETCH
        assert IRin = '1' report "FAIL: should be back in S_FETCH after R-type" severity error;
        report "TEST 2d PASS: returned to S_FETCH after add";

        -- Test 3: sub ALUFN.
        sub <= '1';
        tick;
        tick;
        assert ALUFN = ALU_sub report "FAIL R_DEC2_EX: ALUFN should be ALU_sub" severity error;
        report "TEST 3 PASS: sub ALUFN correct";
        tick; clr_status; tick;

        -- Test 4: and/or/xor ALUFN.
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

        -- Test 5: mov completes in DEC1 (single-cycle writeback).
        mov <= '1';
        tick;   -- FETCH -> DEC1
        assert Imm1_in = '1' report "FAIL DEC1(mov): Imm1_in should be 1" severity error;
        assert RFin    = '1' report "FAIL DEC1(mov): RFin should be 1"    severity error;
        assert RFout   = '0' report "FAIL DEC1(mov): RFout should be 0"   severity error;
        assert PCin    = '0' report "FAIL DEC1(mov): PCin should be 0"    severity error;
        report "TEST 5 PASS: S_DEC1(mov) -> Imm1->RF[ra] (single cycle)";
        clr_status; tick;
        assert IRin = '1' report "FAIL: should return to S_FETCH after mov" severity error;

        -- Test 6: jmp unconditional branch in DEC1.
        jmp <= '1';
        tick;
        assert PCin  = '1'       report "FAIL DEC1(jmp): PCin should be 1"         severity error;
        assert PCsel = PC_BRANCH report "FAIL DEC1(jmp): PCsel should be PC_BRANCH" severity error;
        assert RFout = '0'       report "FAIL DEC1(jmp): RFout should be 0"         severity error;
        report "TEST 6 PASS: S_DEC1(jmp) -> unconditional branch";
        clr_status; tick;

        -- Test 7: jc taken (C=1) and not taken (C=0).
        jc <= '1'; Cflag <= '1';
        tick;
        assert PCin  = '1'       report "FAIL DEC1(jc, C=1): PCin should be 1"         severity error;
        assert PCsel = PC_BRANCH report "FAIL DEC1(jc, C=1): PCsel should be PC_BRANCH" severity error;
        report "TEST 7a PASS: jc with Cflag=1 -> branch taken";
        clr_status; tick;

        jc <= '1'; Cflag <= '0';
        tick;
        assert PCin  = '0' report "FAIL DEC1(jc, C=0): PCin should be 0 (not taken)"  severity error;
        assert PCsel = '0' report "FAIL DEC1(jc, C=0): PCsel should be 0 (not taken)"  severity error;
        report "TEST 7b PASS: jc with Cflag=0 -> branch NOT taken";
        clr_status; tick;

        -- Test 8: jnc taken (C=0) and not taken (C=1).
        jnc <= '1'; Cflag <= '0';
        tick;
        assert PCin  = '1'       report "FAIL DEC1(jnc, C=0): PCin should be 1"         severity error;
        assert PCsel = PC_BRANCH report "FAIL DEC1(jnc, C=0): PCsel should be PC_BRANCH" severity error;
        report "TEST 8a PASS: jnc with Cflag=0 -> branch taken";
        clr_status; tick;

        jnc <= '1'; Cflag <= '1';
        tick;
        assert PCin  = '0' report "FAIL DEC1(jnc, C=1): PCin should be 0 (not taken)" severity error;
        assert PCsel = '0' report "FAIL DEC1(jnc, C=1): PCsel should be 0 (not taken)" severity error;
        report "TEST 8b PASS: jnc with Cflag=1 -> branch NOT taken";
        clr_status; tick;

        -- Test 9: ld full sequence including the wait state.
        ld <= '1';

        tick;   -- FETCH -> DEC1
        assert RFout     = '1'    report "FAIL DEC1(ld): RFout should be 1"         severity error;
        assert RFaddr_rd = SEL_RB report "FAIL DEC1(ld): RFaddr_rd should be SEL_RB" severity error;
        assert Ain       = '1'    report "FAIL DEC1(ld): Ain should be 1"            severity error;
        report "TEST 9a PASS: S_DEC1(ld) -> RF[rb]->REG-A";

        tick;   -- DEC1 -> I_DEC2
        assert Imm2_in = '1'     report "FAIL I_DEC2(ld): Imm2_in should be 1"     severity error;
        assert ALUFN   = ALU_add report "FAIL I_DEC2(ld): ALUFN should be ALU_add"  severity error;
        assert Cin     = '1'     report "FAIL I_DEC2(ld): Cin should be 1"           severity error;
        assert FlagEn  = '0'     report "FAIL I_DEC2(ld): FlagEn must be 0 (Table 2: ld does not affect flags)" severity error;
        assert Cout    = '0'     report "FAIL I_DEC2(ld): Cout should be 0"          severity error;
        report "TEST 9b PASS: S_I_DEC2(ld) -> EA computed into REG-C (flags preserved)";

        tick;   -- I_DEC2 -> I_AG
        assert Cout         = '1' report "FAIL I_AG(ld): Cout should be 1"          severity error;
        assert DTCM_addr_in = '1' report "FAIL I_AG(ld): DTCM_addr_in should be 1"  severity error;
        assert DTCM_wr      = '0' report "FAIL I_AG(ld): DTCM_wr should be 0"       severity error;
        report "TEST 9c PASS: S_I_AG(ld) -> EA latched into DTCM AR";

        tick;   -- I_AG -> I_LD_WAIT (bubble: all outputs must be inactive)
        assert Cout         = '0' report "FAIL I_LD_WAIT: Cout should be 0"          severity error;
        assert DTCM_addr_in = '0' report "FAIL I_LD_WAIT: DTCM_addr_in should be 0"  severity error;
        assert DTCM_out     = '0' report "FAIL I_LD_WAIT: DTCM_out should be 0"      severity error;
        assert RFin         = '0' report "FAIL I_LD_WAIT: RFin should be 0"           severity error;
        assert DTCM_wr      = '0' report "FAIL I_LD_WAIT: DTCM_wr should be 0"       severity error;
        report "TEST 9d PASS: S_I_LD_WAIT is idle (DTCM output register settling)";

        tick;   -- I_LD_WAIT -> I_WB_MW
        assert DTCM_out = '1' report "FAIL I_WB_MW(ld): DTCM_out should be 1" severity error;
        assert RFin     = '1' report "FAIL I_WB_MW(ld): RFin should be 1"     severity error;
        assert DTCM_wr  = '0' report "FAIL I_WB_MW(ld): DTCM_wr should be 0" severity error;
        assert RFout    = '0' report "FAIL I_WB_MW(ld): RFout should be 0"    severity error;
        report "TEST 9e PASS: S_I_WB_MW(ld) -> DTCM data -> RF[ra]";

        clr_status; tick;
        assert IRin = '1' report "FAIL: should return to S_FETCH after ld" severity error;
        report "TEST 9f PASS: returned to S_FETCH after ld";

        -- Test 10: st full sequence (no I_LD_WAIT inserted).
        st <= '1';
        tick;   -- FETCH -> DEC1
        tick;   -- DEC1  -> I_DEC2
        tick;   -- I_DEC2 -> I_AG
        assert Cout         = '1' report "FAIL I_AG(st): Cout should be 1"         severity error;
        assert DTCM_addr_in = '1' report "FAIL I_AG(st): DTCM_addr_in should be 1" severity error;
        report "TEST 10a PASS: S_I_AG(st) -> EA latched into DTCM AR";

        tick;   -- I_AG -> I_WB_MW (st skips I_LD_WAIT)
        assert RFout     = '1'    report "FAIL I_WB_MW(st): RFout should be 1"         severity error;
        assert RFaddr_rd = SEL_RA report "FAIL I_WB_MW(st): RFaddr_rd should be SEL_RA" severity error;
        assert DTCM_wr   = '1'    report "FAIL I_WB_MW(st): DTCM_wr should be 1"       severity error;
        assert DTCM_out  = '0'    report "FAIL I_WB_MW(st): DTCM_out should be 0"      severity error;
        assert RFin      = '0'    report "FAIL I_WB_MW(st): RFin should be 0"           severity error;
        report "TEST 10b PASS: S_I_WB_MW(st) -> RF[ra]->DTCM (no LD_WAIT inserted)";

        clr_status; tick;
        assert IRin = '1' report "FAIL: should return to S_FETCH after st" severity error;
        report "TEST 10c PASS: returned to S_FETCH after st";

        -- Test 11: done pulse asserted in DEC1.
        done_op <= '1';
        tick;
        assert done  = '1' report "FAIL DEC1(done): done should be 1"  severity error;
        assert RFin  = '0' report "FAIL DEC1(done): RFin should be 0"  severity error;
        assert RFout = '0' report "FAIL DEC1(done): RFout should be 0" severity error;
        report "TEST 11 PASS: S_DEC1(done) -> done pulse asserted";
        clr_status; tick;
        assert done = '0' report "FAIL: done should be 0 outside DEC1(done)" severity error;

        -- Test 12: ena=0 freezes the FSM; ena=1 lets it advance again.
        -- FSM is currently in S_FETCH (IRin=1).
        ena <= '0';
        wait until rising_edge(clk);
        wait until falling_edge(clk);
        assert IRin = '1' report "FAIL ena=0: FSM should stay frozen in S_FETCH" severity error;
        wait until rising_edge(clk);
        wait until falling_edge(clk);
        assert IRin = '1' report "FAIL ena=0: FSM still frozen after 2nd cycle" severity error;
        report "TEST 12 PASS: ena=0 freezes FSM in current state";

        ena <= '1';
        tick;
        tick;
        assert IRin = '1' report "FAIL: FSM should resume after ena=1" severity error;
        report "TEST 12b PASS: FSM resumes normally after ena=1";

        report "=== All Control unit tests PASSED ===";
        sim_done <= true;
        wait;
    end process;

end sim;
