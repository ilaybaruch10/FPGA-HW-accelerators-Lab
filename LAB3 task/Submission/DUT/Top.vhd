library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use work.aux_package.all;
--------------------------------------------------------------
-- Top-level DUT (LAB3 spec, Figure 1). Structural wrapper that
-- instantiates the Control unit and Datapath, wires the
-- control/status buses, and forwards the testbench access ports.
--------------------------------------------------------------
entity Top is
	generic( Dwidth	: integer := 16;
			 RFAwidth: integer := 4;
			 MAwidth	: integer := 6;
			 Mdept	: integer := 64);
	port(
		clk, rst, ena	: in  std_logic;
		done				: out std_logic;

		-- Testbench access ports
		TBactive			: in  std_logic;
		ITCM_tb_wr		: in  std_logic;
		ITCM_tb_addr_in: in  std_logic_vector(MAwidth-1 downto 0);
		ITCM_tb_in		: in  std_logic_vector(Dwidth-1 downto 0);
		DTCM_tb_wr		: in  std_logic;
		DTCM_tb_addr_in: in  std_logic_vector(MAwidth-1 downto 0);
		DTCM_tb_addr_out:in  std_logic_vector(MAwidth-1 downto 0);
		DTCM_tb_in		: in  std_logic_vector(Dwidth-1 downto 0);
		DTCM_tb_out		: out std_logic_vector(Dwidth-1 downto 0)
	);
end Top;
--------------------------------------------------------------
architecture struct of Top is

	-- Control -> Datapath
	signal IRin, PCin, PCsel       : std_logic;
	signal Ain, Cin, FlagEn, Cout  : std_logic;
	signal RFin, RFout             : std_logic;
	signal Imm1_in, Imm2_in        : std_logic;
	signal DTCM_addr_in            : std_logic;
	signal DTCM_out                : std_logic;
	signal DTCM_wr                 : std_logic;
	signal RFaddr_rd               : std_logic_vector(1 downto 0);
	signal RFaddr_wr               : std_logic_vector(1 downto 0);
	signal ALUFN                   : std_logic_vector(3 downto 0);

	-- Datapath -> Control
	signal add_op, sub_op, and_op, or_op, xor_op : std_logic;
	signal jmp_op, jc_op, jnc_op                 : std_logic;
	signal mov_op, ld_op, st_op, done_op         : std_logic;
	signal Cflag, Zflag, Nflag                   : std_logic;

begin
	U_DP : Datapath
		generic map(Dwidth   => Dwidth,
						RFAwidth => RFAwidth,
						MAwidth  => MAwidth,
						Mdept    => Mdept)
		port map(
			clk          => clk,
			rst          => rst,

			-- Control inputs
			IRin         => IRin,
			PCin         => PCin,
			PCsel        => PCsel,
			Ain          => Ain,
			Cin          => Cin,
			FlagEn       => FlagEn,
			Cout         => Cout,
			RFin         => RFin,
			RFout        => RFout,
			RFaddr_rd    => RFaddr_rd,
			RFaddr_wr    => RFaddr_wr,
			Imm1_in      => Imm1_in,
			Imm2_in      => Imm2_in,
			DTCM_addr_in => DTCM_addr_in,
			DTCM_out     => DTCM_out,
			DTCM_wr      => DTCM_wr,
			ALUFN        => ALUFN,

			-- Status outputs
			Cflag        => Cflag,
			Zflag        => Zflag,
			Nflag        => Nflag,
			add_op       => add_op,
			sub_op       => sub_op,
			and_op       => and_op,
			or_op        => or_op,
			xor_op       => xor_op,
			jmp_op       => jmp_op,
			jc_op        => jc_op,
			jnc_op       => jnc_op,
			mov_op       => mov_op,
			ld_op        => ld_op,
			st_op        => st_op,
			done_op      => done_op,

			-- Testbench access (pass-through)
			TBactive         => TBactive,
			ITCM_tb_wr       => ITCM_tb_wr,
			ITCM_tb_addr_in  => ITCM_tb_addr_in,
			ITCM_tb_in       => ITCM_tb_in,
			DTCM_tb_wr       => DTCM_tb_wr,
			DTCM_tb_addr_in  => DTCM_tb_addr_in,
			DTCM_tb_addr_out => DTCM_tb_addr_out,
			DTCM_tb_in       => DTCM_tb_in,
			DTCM_tb_out      => DTCM_tb_out
		);

	U_CTRL : Control
		port map(
			clk          => clk,
			rst          => rst,
			ena          => ena,

			-- Status inputs
			st           => st_op,
			ld           => ld_op,
			mov          => mov_op,
			done_op      => done_op,
			add          => add_op,
			sub          => sub_op,
			jmp          => jmp_op,
			jc           => jc_op,
			jnc          => jnc_op,
			andOp        => and_op,
			orOp         => or_op,
			xorOp        => xor_op,
			Nflag        => Nflag,
			Zflag        => Zflag,
			Cflag        => Cflag,

			-- Control outputs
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

			-- One-cycle done pulse to testbench
			done         => done
		);

end struct;
