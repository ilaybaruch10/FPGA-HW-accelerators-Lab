library ieee;
use ieee.std_logic_1164.all;
use work.aux_package.all;
--------------------------------------------------------------
-- Control Unit for the SRMC 1-bus multi-cycle CPU.
-- Mealy FSM with synchronized outputs.
--
-- FlagEn is gated separately from Cin so I-type EA computation
-- does not corrupt C/Z/N (Table 2: flags affected by R-type only).
--------------------------------------------------------------
entity Control is
    port(
        clk      : in  std_logic;
        rst      : in  std_logic;
        ena      : in  std_logic;

        -- Status inputs (decoded opcode + ALU flags)
        st       : in  std_logic;
        ld       : in  std_logic;
        mov      : in  std_logic;
        done_op  : in  std_logic;
        add      : in  std_logic;
        sub      : in  std_logic;
        jmp      : in  std_logic;
        jc       : in  std_logic;
        jnc      : in  std_logic;
        andOp    : in  std_logic;
        orOp     : in  std_logic;
        xorOp    : in  std_logic;
        Nflag    : in  std_logic;
        Zflag    : in  std_logic;
        Cflag    : in  std_logic;

        -- Control outputs to datapath
        DTCM_wr      : out std_logic;
        Cin          : out std_logic;
        FlagEn       : out std_logic;
        Cout         : out std_logic;
        DTCM_addr_in : out std_logic;
        DTCM_out     : out std_logic;
        ALUFN        : out std_logic_vector(3 downto 0);
        Ain          : out std_logic;
        RFin         : out std_logic;
        RFout        : out std_logic;
        RFaddr_rd    : out std_logic_vector(1 downto 0);
        RFaddr_wr    : out std_logic_vector(1 downto 0);
        IRin         : out std_logic;
        PCin         : out std_logic;
        PCsel        : out std_logic;
        Imm1_in      : out std_logic;
        Imm2_in      : out std_logic;
        done         : out std_logic
    );
end Control;
--------------------------------------------------------------
architecture FSM of Control is

    type state_t is (
        S_FETCH,
        S_DEC1,
        S_R_DEC2_EX,
        S_R_WB,
        S_I_DEC2,
        S_I_AG,
        S_I_LD_WAIT,    -- bubble cycle for DTCM registered read
        S_I_WB_MW
    );

    signal current_state : state_t;
    signal next_state    : state_t;

begin

    -- State register: async reset, ena gates the transition.
    state_reg: process(clk, rst)
    begin
        if rst = '1' then
            current_state <= S_FETCH;
        elsif rising_edge(clk) then
            if ena = '1' then
                current_state <= next_state;
            end if;
        end if;
    end process state_reg;

    -- Next-state and output logic (combinational).
    fsm_out: process(current_state,
                     st, ld, mov, done_op,
                     add, sub, jmp, jc, jnc, andOp, orOp, xorOp,
                     Nflag, Zflag, Cflag)
    begin
        -- Inactive defaults
        DTCM_wr      <= '0';
        Cin          <= '0';
        FlagEn       <= '0';
        Cout         <= '0';
        DTCM_addr_in <= '0';
        DTCM_out     <= '0';
        ALUFN        <= ALU_ADD;
        Ain          <= '0';
        RFin         <= '0';
        RFout        <= '0';
        RFaddr_rd    <= SEL_RB;
        RFaddr_wr    <= SEL_RA;
        IRin         <= '0';
        PCin         <= '0';
        PCsel        <= PC_SEQ;
        Imm1_in      <= '0';
        Imm2_in      <= '0';
        done         <= '0';
        next_state   <= S_FETCH;

        case current_state is

            -- FETCH: ITCM[PC] -> IR, PC <- PC+1
            when S_FETCH =>
                IRin       <= '1';
                PCin       <= '1';
                PCsel      <= PC_SEQ;
                next_state <= S_DEC1;

            -- DEC1: decode and dispatch. Single-cycle ops (mov, jmp,
            -- jc/jnc, done) complete here; multi-cycle ops load
            -- RF[rb] into REG-A and continue.
            when S_DEC1 =>

                if (add='1' or sub='1' or andOp='1' or orOp='1' or xorOp='1') then
                    RFout      <= '1';
                    RFaddr_rd  <= SEL_RB;
                    Ain        <= '1';
                    next_state <= S_R_DEC2_EX;

                elsif (ld='1' or st='1') then
                    RFout      <= '1';
                    RFaddr_rd  <= SEL_RB;
                    Ain        <= '1';
                    next_state <= S_I_DEC2;

                elsif mov = '1' then
                    Imm1_in    <= '1';
                    RFin       <= '1';
                    next_state <= S_FETCH;

                elsif jmp = '1' then
                    PCin       <= '1';
                    PCsel      <= PC_BRANCH;
                    next_state <= S_FETCH;

                elsif jc = '1' then
                    if Cflag = '1' then
                        PCin  <= '1';
                        PCsel <= PC_BRANCH;
                    end if;
                    next_state <= S_FETCH;

                elsif jnc = '1' then
                    if Cflag = '0' then
                        PCin  <= '1';
                        PCsel <= PC_BRANCH;
                    end if;
                    next_state <= S_FETCH;

                elsif done_op = '1' then
                    done       <= '1';
                    next_state <= S_FETCH;

                else
                    next_state <= S_FETCH;
                end if;

            -- R-type execute: RF[rc] on bus, run ALU, latch REG-C and flags.
            when S_R_DEC2_EX =>
                RFout     <= '1';
                RFaddr_rd <= SEL_RC;

                if    add   = '1' then ALUFN <= ALU_ADD;
                elsif sub   = '1' then ALUFN <= ALU_SUB;
                elsif andOp = '1' then ALUFN <= ALU_AND;
                elsif orOp  = '1' then ALUFN <= ALU_OR;
                elsif xorOp = '1' then ALUFN <= ALU_XOR;
                else                   ALUFN <= ALU_ADD;
                end if;

                Cin        <= '1';
                FlagEn     <= '1';  -- R-type only updates C/Z/N (Table 2)
                next_state <= S_R_WB;

            -- R-type writeback: REG-C -> RF[ra].
            when S_R_WB =>
                Cout       <= '1';
                RFin       <= '1';
                next_state <= S_FETCH;

            -- I-type EA: REG-C <- REG-A + sign_ext(IR[3:0]).
            -- FlagEn stays '0' so ld/st do not corrupt flags (Table 2).
            when S_I_DEC2 =>
                Imm2_in    <= '1';
                ALUFN      <= ALU_ADD;
                Cin        <= '1';
                next_state <= S_I_AG;

            -- I-type address gen: drive EA on bus, latch DTCM address reg.
            when S_I_AG =>
                Cout         <= '1';
                DTCM_addr_in <= '1';
                if ld = '1' then
                    next_state <= S_I_LD_WAIT;
                else
                    next_state <= S_I_WB_MW;
                end if;

            -- Bubble cycle: lets DTCM registered output capture M[EA]
            -- before writeback.
            when S_I_LD_WAIT =>
                next_state <= S_I_WB_MW;

            -- ld: DTCM -> RF[ra].  st: RF[ra] -> DTCM[addr].
            when S_I_WB_MW =>
                if ld = '1' then
                    DTCM_out <= '1';
                    RFin     <= '1';

                elsif st = '1' then
                    RFout     <= '1';
                    RFaddr_rd <= SEL_RA;
                    DTCM_wr   <= '1';
                end if;
                next_state <= S_FETCH;

            when others =>
                next_state <= S_FETCH;

        end case;
    end process fsm_out;

end FSM;
