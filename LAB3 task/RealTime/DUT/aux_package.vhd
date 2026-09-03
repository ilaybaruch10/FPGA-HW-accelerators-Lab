library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
--------------------------------------------------------------
package aux_package is

	--------------------------------------------------------
	-- SRMC opcodes (Table 2 of LAB3 spec)
	--------------------------------------------------------
	constant OPC_add  : std_logic_vector(3 downto 0) := "0000";
	constant OPC_sub  : std_logic_vector(3 downto 0) := "0001";
	constant OPC_and  : std_logic_vector(3 downto 0) := "0010";
	constant OPC_or   : std_logic_vector(3 downto 0) := "0011";
	constant OPC_xor  : std_logic_vector(3 downto 0) := "0100";
	constant OPC_jmp  : std_logic_vector(3 downto 0) := "0111";
	constant OPC_jc   : std_logic_vector(3 downto 0) := "1000";
	constant OPC_jnc  : std_logic_vector(3 downto 0) := "1001";
	constant OPC_jn  : std_logic_vector(3 downto 0) := "1010";
	constant OPC_mov  : std_logic_vector(3 downto 0) := "1100";
	constant OPC_ld   : std_logic_vector(3 downto 0) := "1101";
	constant OPC_st   : std_logic_vector(3 downto 0) := "1110";
	constant OPC_done : std_logic_vector(3 downto 0) := "1111";

	--------------------------------------------------------
	-- ALU function codes (same encoding as the R-type OPCs)
	--------------------------------------------------------
	constant ALU_add  : std_logic_vector(3 downto 0) := "0000";
	constant ALU_sub  : std_logic_vector(3 downto 0) := "0001";
	constant ALU_and  : std_logic_vector(3 downto 0) := "0010";
	constant ALU_or   : std_logic_vector(3 downto 0) := "0011";
	constant ALU_xor  : std_logic_vector(3 downto 0) := "0100";

    ----------------------------------------------------------------
    -- RF read-address mux select codes (RFaddr_rd, 2-bit)
    --   SEL_RA : read IR[11:8]  (ra field - used in st data read)
    --   SEL_RB : read IR[7:4]   (rb field - base register)
    --   SEL_RC : read IR[3:0]   (rc field - 2nd ALU operand in R-type)
    -- ----------------------------------------------------------------
    constant SEL_RA : std_logic_vector(1 downto 0) := "00";
    constant SEL_RB : std_logic_vector(1 downto 0) := "01";
    constant SEL_RC : std_logic_vector(1 downto 0) := "10";

	----------------------------------------------------------------
    -- PCsel mux codes
    --   PC_SEQ    : PC <- PC + 1                        (sequential)
    --   PC_BRANCH : PC <- (PC+1) + sign_ext(offset)    (branch taken)
    -- ----------------------------------------------------------------
    constant PC_SEQ    : std_logic := '0';
    constant PC_BRANCH : std_logic := '1';
	
	-- ----------------------------------------------------------------
    -- CPU parameters
    -- ----------------------------------------------------------------
    constant DWIDTH : integer := 16;   -- data / bus width (bits)
    constant AWIDTH : integer := 6;    -- memory address width (64 words)
    constant RFAW   : integer := 4;    -- register file address width (16 regs)


	--------------------------------------------------------
	-- Component declarations for the provided memories / RF
	--------------------------------------------------------
	component RF is
	generic( Dwidth: integer:=16;
			 Awidth: integer:=4);
	port(	clk,rst,WregEn: in std_logic;
			WregData:	in std_logic_vector(Dwidth-1 downto 0);
			WregAddr,RregAddr:
						in std_logic_vector(Awidth-1 downto 0);
			RregData: 	out std_logic_vector(Dwidth-1 downto 0)
	);
	end component;

	component dataMem is
	generic( Dwidth: integer:=16;
			 Awidth: integer:=6;
			 dept:   integer:=64);
	port(	clk,memEn: in std_logic;
			WmemData:	in std_logic_vector(Dwidth-1 downto 0);
			WmemAddr,RmemAddr:
						in std_logic_vector(Awidth-1 downto 0);
			RmemData: 	out std_logic_vector(Dwidth-1 downto 0)
	);
	end component;

	component ProgMem is
	generic( Dwidth: integer:=16;
			 Awidth: integer:=6;
			 dept:   integer:=64);
	port(	clk,memEn: in std_logic;
			WmemData:	in std_logic_vector(Dwidth-1 downto 0);
			WmemAddr,RmemAddr:
						in std_logic_vector(Awidth-1 downto 0);
			RmemData: 	out std_logic_vector(Dwidth-1 downto 0)
	);
	end component;

	component BidirPin is
	generic( width: integer:=16);
	port(	Dout:	in		std_logic_vector(width-1 downto 0);
			en:		in		std_logic;
			Din:	out		std_logic_vector(width-1 downto 0);
			IOpin:	inout	std_logic_vector(width-1 downto 0)
	);
	end component;

	component Datapath is
	generic( Dwidth	: integer := 16;
			 RFAwidth: integer := 4;
			 MAwidth	: integer := 6;
			 Mdept	: integer := 64);
	port(
		clk, rst	: in  std_logic;
		IRin, PCin, PCsel, Ain, Cin, FlagEn, Cout,
		RFin, RFout, Imm1_in, Imm2_in,
		DTCM_addr_in, DTCM_out, DTCM_wr : in std_logic;
		RFaddr_rd, RFaddr_wr : in std_logic_vector(1 downto 0);
		ALUFN	: in  std_logic_vector(3 downto 0);
		Cflag, Zflag, Nflag : out std_logic;
		add_op, sub_op, and_op, or_op, xor_op,jn_op,
		jmp_op, jc_op, jnc_op, mov_op, ld_op, st_op, done_op : out std_logic;
		TBactive, ITCM_tb_wr, DTCM_tb_wr : in std_logic;
		ITCM_tb_addr_in, DTCM_tb_addr_in, DTCM_tb_addr_out : in std_logic_vector(5 downto 0);
		ITCM_tb_in, DTCM_tb_in : in std_logic_vector(15 downto 0);
		DTCM_tb_out : out std_logic_vector(15 downto 0)
	);
	end component;

	component Control is
	port(
		clk, rst, ena : in std_logic;
		-- Status inputs from Datapath
		st, ld, mov, done_op,
		add, sub, jmp, jc, jnc,jn,
		andOp, orOp, xorOp,
		Nflag, Zflag, Cflag : in std_logic;
		-- Control outputs to Datapath
		DTCM_wr, Cin, FlagEn, Cout,
		DTCM_addr_in, DTCM_out,
		Ain, RFin, RFout,
		IRin, PCin, PCsel,
		Imm1_in, Imm2_in : out std_logic;
		ALUFN     : out std_logic_vector(3 downto 0);
		RFaddr_rd : out std_logic_vector(1 downto 0);
		RFaddr_wr : out std_logic_vector(1 downto 0);
		done      : out std_logic
	);
	end component;

	component Top is
	generic( Dwidth	: integer := 16;
			 RFAwidth: integer := 4;
			 MAwidth	: integer := 6;
			 Mdept	: integer := 64);
	port(
		clk, rst, ena	: in  std_logic;
		done				: out std_logic;
		TBactive, ITCM_tb_wr, DTCM_tb_wr : in std_logic;
		ITCM_tb_addr_in, DTCM_tb_addr_in, DTCM_tb_addr_out : in std_logic_vector(5 downto 0);
		ITCM_tb_in, DTCM_tb_in : in std_logic_vector(15 downto 0);
		DTCM_tb_out : out std_logic_vector(15 downto 0)
	);
	end component;

end aux_package;
