---------------------------------------------------------------------------------------------
-- Copyright 2025 Hananya Ribo 
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
---------------------------------------------------------------------------------------------
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
USE work.cond_comilation_package.ALL;
USE work.aux_package.ALL;

ENTITY MIPS_tb IS
	generic( 
		WORD_GRANULARITY : boolean 	:= G_WORD_GRANULARITY;
	    	MODELSIM : integer 		:= G_MODELSIM;
		DATA_BUS_WIDTH : integer 	:= 32;
		ITCM_ADDR_WIDTH : integer 	:= G_ADDRWIDTH;
		DTCM_ADDR_WIDTH : integer 	:= G_ADDRWIDTH;
		PC_WIDTH : integer 		:= 10;
		FUNCT_WIDTH : integer 		:= 6;
		DATA_WORDS_NUM : integer 	:= G_DATA_WORDS_NUM;
		CLK_CNT_WIDTH : integer 	:= 16;
		INST_CNT_WIDTH : integer 	:= 16
	);
END MIPS_tb ;

ARCHITECTURE struct OF MIPS_tb IS

   -- Internal signal declarations
   SIGNAL rst_tb_i           	: STD_LOGIC;
   SIGNAL clk_tb_i           	: STD_LOGIC;
   SIGNAL BPADDR_tb_i		: STD_LOGIC; 
   SIGNAL IFpc_tb_o            	: STD_LOGIC_VECTOR( 9 DOWNTO 0 );
   SIGNAL IDpc_tb_o            	: STD_LOGIC_VECTOR( 9 DOWNTO 0 );
   SIGNAL EXpc_tb_o            	: STD_LOGIC_VECTOR( 9 DOWNTO 0 );
   SIGNAL MEMpc_tb_o           	: STD_LOGIC_VECTOR( 9 DOWNTO 0 );
   SIGNAL WBpc_tb_o            	: STD_LOGIC_VECTOR( 9 DOWNTO 0 );
   SIGNAL IFinstruction_tb_o   	: STD_LOGIC_VECTOR( 31 DOWNTO 0 );
   SIGNAL IDinstruction_tb_o   	: STD_LOGIC_VECTOR( 31 DOWNTO 0 );
   SIGNAL EXinstruction_tb_o   	: STD_LOGIC_VECTOR( 31 DOWNTO 0 );
   SIGNAL MEMinstruction_tb_o  	: STD_LOGIC_VECTOR( 31 DOWNTO 0 );
   SIGNAL WBinstruction_tb_o   	: STD_LOGIC_VECTOR( 31 DOWNTO 0 );
   SIGNAL INSTCNT_tb_o         	: STD_LOGIC_VECTOR( 15 DOWNTO 0 );
   SIGNAL CLKCNT_tb_o          	: STD_LOGIC_VECTOR( 15 DOWNTO 0 );
   SIGNAL STCNT_tb_o           	: STD_LOGIC_VECTOR( 7 DOWNTO 0 );
   SIGNAL FHCNT_tb_o           	: STD_LOGIC_VECTOR( 7 DOWNTO 0 );
   SIGNAL STRIGERR_tb_o        	: STD_LOGIC;

   
BEGIN

	CORE : MIPS
	generic map(
		WORD_GRANULARITY 			=> WORD_GRANULARITY,
	    	MODELSIM 				=> MODELSIM,
		DATA_BUS_WIDTH				=> DATA_BUS_WIDTH,
		ITCM_ADDR_WIDTH				=> ITCM_ADDR_WIDTH,
		DTCM_ADDR_WIDTH				=> DTCM_ADDR_WIDTH,
		PC_WIDTH				=> PC_WIDTH,
		FUNCT_WIDTH				=> FUNCT_WIDTH,
		DATA_WORDS_NUM				=> DATA_WORDS_NUM,
		CLK_CNT_WIDTH				=> CLK_CNT_WIDTH,
		INST_CNT_WIDTH				=> INST_CNT_WIDTH
	)
	PORT MAP (
    		rst_i               => rst_tb_i,
    		clk_i               => clk_tb_i,
    		RUN_en	           => BPADDR_tb_i,
    		IFpc_o              => IFpc_tb_o,
    		IDpc_o              => IDpc_tb_o,
    		EXpc_o              => EXpc_tb_o,
    		MEMpc_o             => MEMpc_tb_o,
    		WBpc_o              => WBpc_tb_o,
    		IFinstruction_o     => IFinstruction_tb_o,
    		IDinstruction_o     => IDinstruction_tb_o,
    		EXinstruction_o     => EXinstruction_tb_o,
    		MEMinstruction_o    => MEMinstruction_tb_o,
    		WBinstruction_o     => WBinstruction_tb_o,
    		INSTCNT_o           => INSTCNT_tb_o,
    		CLKCNT_o            => CLKCNT_tb_o,
    		STCNT_o             => STCNT_tb_o,
    		FHCNT_o             => FHCNT_tb_o
   
		);


	--------------------------------------------------------------------
	gen_clk : process
	begin
		while true loop
			clk_tb_i <= '0';
			wait for 50 ns;
			clk_tb_i <= '1';
			wait for 50 ns;
		end loop;
	end process;

	gen_rst : process
	begin
		rst_tb_i <= '1', '0' after 200 ns;
		wait;
	end process;

END struct;

