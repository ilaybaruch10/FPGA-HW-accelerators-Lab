library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use work.aux_package.all;
--------------------------------------------------------------
-- SRMC Datapath (Figure 2 of LAB3 spec)
--------------------------------------------------------------
entity Datapath is
	generic( Dwidth	: integer := 16;
			 RFAwidth: integer := 4;
			 MAwidth	: integer := 6;
			 Mdept	: integer := 64);
	port(
		clk, rst	: in  std_logic;
		-- Control inputs (from Control Unit, Figure 3) --------
		IRin			: in  std_logic;
		PCin			: in  std_logic;
		PCsel			: in  std_logic;  -- 0:PC+1 ; 1:PC+1+IR<7..0>
		Ain			: in  std_logic;
		Cin			: in  std_logic;  -- latch ALU result into REG-C
		FlagEn		: in  std_logic;  -- latch C/Z/N flags (R-type only)
		Cout			: in  std_logic;
		RFin			: in  std_logic;
		RFout			: in  std_logic;
		RFaddr_rd	: in  std_logic_vector(1 downto 0); -- 00:ra 01:rb 10:rc
		RFaddr_wr	: in  std_logic_vector(1 downto 0); -- 00:ra 01:rb 10:rc
		Imm1_in		: in  std_logic;
		Imm2_in		: in  std_logic;
		DTCM_addr_in: in  std_logic;
		DTCM_out		: in  std_logic;
		DTCM_wr		: in  std_logic;
		ALUFN			: in  std_logic_vector(3 downto 0);
		-- Status outputs (to Control Unit) ---------------------
		Cflag			: out std_logic;
		Zflag			: out std_logic;
		Nflag			: out std_logic;
		-- OPC one-hot (to Control Unit) ------------------------
		add_op		: out std_logic;
		sub_op		: out std_logic;
		and_op		: out std_logic;
		or_op			: out std_logic;
		xor_op		: out std_logic;
		jmp_op		: out std_logic;
		jc_op			: out std_logic;
		jnc_op		: out std_logic;
		jn_op		: out std_logic;
		mov_op		: out std_logic;
		ld_op			: out std_logic;
		st_op			: out std_logic;
		done_op		: out std_logic;
		-- Test-bench access -----------------------------------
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
end Datapath;
--------------------------------------------------------------
architecture struct of Datapath is

	-- Internal tri-state bus
	signal BUS_w		: std_logic_vector(Dwidth-1 downto 0);

	-- Instruction register & decoded fields
	signal IR_q		: std_logic_vector(Dwidth-1 downto 0);
	signal OPC_w		: std_logic_vector(3 downto 0);
	signal ra_w, rb_w, rc_w : std_logic_vector(RFAwidth-1 downto 0);

	-- Sign-extended immediates
	signal Imm1_w		: std_logic_vector(Dwidth-1 downto 0); -- ext IR<7..0>
	signal Imm2_w		: std_logic_vector(Dwidth-1 downto 0); -- ext IR<3..0>

	-- Register file wiring
	signal RFaddr_r_w	: std_logic_vector(RFAwidth-1 downto 0);
	signal RFaddr_w_w	: std_logic_vector(RFAwidth-1 downto 0);
	signal RFrd_data	: std_logic_vector(Dwidth-1 downto 0);

	-- REG-A and ALU
	signal A_q		: std_logic_vector(Dwidth-1 downto 0);
	signal ALU_y_w	: std_logic_vector(Dwidth-1 downto 0);
	signal ALU_C_w, ALU_Z_w, ALU_N_w : std_logic;

	-- REG-C
	signal C_q		: std_logic_vector(Dwidth-1 downto 0);
	signal Cflag_q, Zflag_q, Nflag_q : std_logic;

	-- PC + ITCM
	signal PC_q		: std_logic_vector(MAwidth-1 downto 0);
	signal PC_offset	: std_logic_vector(7 downto 0);  -- sub-mux output
	signal ITCM_dout	: std_logic_vector(Dwidth-1 downto 0);

	-- DTCM + AR
	signal DTCM_AR_q	: std_logic_vector(MAwidth-1 downto 0);
	signal DTCM_raddr	: std_logic_vector(MAwidth-1 downto 0);
	signal DTCM_waddr	: std_logic_vector(MAwidth-1 downto 0);
	signal DTCM_din	: std_logic_vector(Dwidth-1 downto 0);
	signal DTCM_dout_w: std_logic_vector(Dwidth-1 downto 0);
	signal DTCM_en	: std_logic;

begin
	--------------------------------------------------------
	-- Instruction Register
	--------------------------------------------------------
	IR_proc: process(clk, rst)
	begin
		if rst = '1' then
			IR_q <= (others => '0');
		elsif clk'event and clk = '1' then
			if IRin = '1' then
				IR_q <= ITCM_dout;
			end if;
		end if;
	end process;

	OPC_w <= IR_q(15 downto 12);
	ra_w  <= IR_q(11 downto  8);
	rb_w  <= IR_q( 7 downto  4);
	rc_w  <= IR_q( 3 downto  0);

	--------------------------------------------------------
	-- OPC one-hot decoder
	--------------------------------------------------------
	add_op  <= '1' when OPC_w = OPC_add  else '0';
	sub_op  <= '1' when OPC_w = OPC_sub  else '0';
	and_op  <= '1' when OPC_w = OPC_and  else '0';
	or_op   <= '1' when OPC_w = OPC_or   else '0';
	xor_op  <= '1' when OPC_w = OPC_xor  else '0';
	jmp_op  <= '1' when OPC_w = OPC_jmp  else '0';
	jc_op   <= '1' when OPC_w = OPC_jc   else '0';
	jnc_op  <= '1' when OPC_w = OPC_jnc  else '0';
	jn_op  	<= '1' when OPC_w = OPC_jn  else '0';
	mov_op  <= '1' when OPC_w = OPC_mov  else '0';
	ld_op   <= '1' when OPC_w = OPC_ld   else '0';
	st_op   <= '1' when OPC_w = OPC_st   else '0';
	done_op <= '1' when OPC_w = OPC_done else '0';

	--------------------------------------------------------
	-- Sign-extended immediates (Figure 2)
	--   Imm1 : sign-ext IR<7..0>  (mov, jmp/jc/jnc offsets)
	--   Imm2 : sign-ext IR<3..0>  (ld/st offsets)
	--------------------------------------------------------
	Imm1_w <= (Dwidth-1 downto 8 => IR_q(7)) & IR_q(7 downto 0);
	Imm2_w <= (Dwidth-1 downto 4 => IR_q(3)) & IR_q(3 downto 0);

	--------------------------------------------------------
	-- Register File address muxes + instantiation
	--------------------------------------------------------
	RFaddr_r_w <= ra_w when RFaddr_rd = "00" else
				  rb_w when RFaddr_rd = "01" else
				  rc_w when RFaddr_rd = "10" else
				  (others => '0');

	RFaddr_w_w <= ra_w when RFaddr_wr = "00" else
				  rb_w when RFaddr_wr = "01" else
				  rc_w when RFaddr_wr = "10" else
				  (others => '0');

	U_RF : RF
		generic map(Dwidth => Dwidth, Awidth => RFAwidth)
		port map(
			clk		=> clk,
			rst		=> rst,
			WregEn	=> RFin,
			WregData	=> BUS_w,
			WregAddr	=> RFaddr_w_w,
			RregAddr	=> RFaddr_r_w,
			RregData	=> RFrd_data
		);

	--------------------------------------------------------
	-- REG-A (first ALU operand, from bus)
	--------------------------------------------------------
	A_proc: process(clk, rst)
	begin
		if rst = '1' then
			A_q <= (others => '0');
		elsif clk'event and clk = '1' then
			if Ain = '1' then
				A_q <= BUS_w;
			end if;
		end if;
	end process;

	--------------------------------------------------------
	-- ALU (combinational); second operand = current bus
	--------------------------------------------------------
	ALU_proc: process(A_q, BUS_w, ALUFN)
		variable A_v, B_v, Y_v : std_logic_vector(Dwidth downto 0);
	begin
		A_v := '0' & A_q;
		B_v := '0' & BUS_w;
		case ALUFN is
			when ALU_add => Y_v := A_v + B_v;
								 ALU_C_w <= Y_v(Dwidth);
			when ALU_sub => Y_v := A_v - B_v;
								 ALU_C_w <= not Y_v(Dwidth); -- 1 => no borrow (A>=B)
			when ALU_and => Y_v := '0' & (A_q and BUS_w);
								 ALU_C_w <= '0';
			when ALU_or  => Y_v := '0' & (A_q or  BUS_w);
								 ALU_C_w <= '0';
			when ALU_xor => Y_v := '0' & (A_q xor BUS_w);
								 ALU_C_w <= '0';
			when others  => Y_v := (others => '0');
								 ALU_C_w <= '0';
		end case;
		ALU_y_w <= Y_v(Dwidth-1 downto 0);
		if Y_v(Dwidth-1 downto 0) = conv_std_logic_vector(0, Dwidth) then
			ALU_Z_w <= '1';
		else
			ALU_Z_w <= '0';
		end if;
		ALU_N_w <= Y_v(Dwidth-1);
	end process;

	--------------------------------------------------------
	-- REG-C : latches ALU result + flags
	--------------------------------------------------------
	-- REG-C result and flag flops have INDEPENDENT enables:
	--   Cin    : latch ALU result into C_q (asserted on R-type WB prep
	--            AND on I-type EA computation).
	--   FlagEn : latch C/Z/N (asserted ONLY on R-type DEC2_EX).
	-- This matches Table 2: ld/st/jmp/jc/jnc/mov/done do not affect flags.
	C_proc: process(clk, rst)
	begin
		if rst = '1' then
			C_q     <= (others => '0');
			Cflag_q <= '0';
			Zflag_q <= '0';
			Nflag_q <= '0';
		elsif clk'event and clk = '1' then
			if Cin = '1' then
				C_q     <= ALU_y_w;
			end if;
			if FlagEn = '1' then
				Cflag_q <= ALU_C_w;
				Zflag_q <= ALU_Z_w;
				Nflag_q <= ALU_N_w;
			end if;
		end if;
	end process;

	Cflag <= Cflag_q;
	Zflag <= Zflag_q;
	Nflag <= Nflag_q;

	--------------------------------------------------------
	-- Program Counter (Figure 2):
	--   PC_offset = "0...0"      when PCsel = '0'   (sequential)
	--             = IR<7..0>     when PCsel = '1'   (branch taken)
	--   PC_next   = PC + 1 + sign_ext(PC_offset)
	--------------------------------------------------------
	PC_offset <= IR_q(7 downto 0) when PCsel = '1' else (others => '0');

	-- 2's-complement low-6-bit truncation of PC_offset wraps correctly mod 64
	PC_proc: process(clk, rst)
	begin
		if rst = '1' then
			PC_q <= (others => '0');
		elsif clk'event and clk = '1' then
			if PCin = '1' then
				if PCsel = '0' then
					PC_q <= PC_q + 1;
				else
					PC_q <= PC_q + PC_offset(MAwidth-1 downto 0);
				end if;
			end if;
		end if;
	end process;

	--------------------------------------------------------
	-- ITCM (ProgMem) - separate read (CPU) and write (TB) ports
	--   No TBactive mux: CPU only reads, TB only writes.
	--------------------------------------------------------
	U_ITCM : ProgMem
		generic map(Dwidth => Dwidth, Awidth => MAwidth, dept => Mdept)
		port map(
			clk		=> clk,
			memEn	=> ITCM_tb_wr,         -- only TB ever writes
			WmemData	=> ITCM_tb_in,
			WmemAddr	=> ITCM_tb_addr_in,
			RmemAddr	=> PC_q,
			RmemData	=> ITCM_dout
		);

	--------------------------------------------------------
	-- DTCM Address Register (latches BUS<5..0> on DTCM_addr_in)
	--------------------------------------------------------
	AR_proc: process(clk, rst)
	begin
		if rst = '1' then
			DTCM_AR_q <= (others => '0');
		elsif clk'event and clk = '1' then
			if DTCM_addr_in = '1' then
				DTCM_AR_q <= BUS_w(MAwidth-1 downto 0);
			end if;
		end if;
	end process;

	--------------------------------------------------------
	-- DTCM (dataMem) with TBactive muxes
	--------------------------------------------------------
	DTCM_raddr <= DTCM_tb_addr_out when TBactive = '1' else DTCM_AR_q;
	DTCM_waddr <= DTCM_tb_addr_in  when TBactive = '1' else DTCM_AR_q;
	DTCM_din   <= DTCM_tb_in       when TBactive = '1' else BUS_w;
	DTCM_en    <= DTCM_tb_wr       when TBactive = '1' else DTCM_wr;

	U_DTCM : dataMem
		generic map(Dwidth => Dwidth, Awidth => MAwidth, dept => Mdept)
		port map(
			clk		=> clk,
			memEn	=> DTCM_en,
			WmemData	=> DTCM_din,
			WmemAddr	=> DTCM_waddr,
			RmemAddr	=> DTCM_raddr,
			RmemData	=> DTCM_dout_w
		);

	DTCM_tb_out <= DTCM_dout_w;

	--------------------------------------------------------
	-- TRI-STATE BUS DRIVERS
	--   Exactly one of {RFout, Cout, DTCM_out, Imm1_in, Imm2_in}
	--   may be asserted in any given cycle.
	--------------------------------------------------------
	BUS_w <= RFrd_data    when RFout    = '1' else (others => 'Z');
	BUS_w <= C_q          when Cout     = '1' else (others => 'Z');
	BUS_w <= DTCM_dout_w  when DTCM_out = '1' else (others => 'Z');
	BUS_w <= Imm1_w       when Imm1_in  = '1' else (others => 'Z');
	BUS_w <= Imm2_w       when Imm2_in  = '1' else (others => 'Z');

end struct;
