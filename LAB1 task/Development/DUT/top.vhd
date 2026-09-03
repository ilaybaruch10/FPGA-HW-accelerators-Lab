LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
-------------------------------------
ENTITY top IS
  GENERIC (n : INTEGER := 8;
		   k : integer := 3;   -- k=log2(n)
		   m : integer := 4	); -- m=2^(k-1)
  PORT (  
		Y_i,X_i: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  ALUFN_i : IN STD_LOGIC_VECTOR (4 DOWNTO 0);
		  ALUout_o: OUT STD_LOGIC_VECTOR(n-1 downto 0);
		  Nflag_o,Cflag_o,Zflag_o,Vflag_o: OUT STD_LOGIC
  ); -- Zflag,Cflag,Nflag,Vflag
END top;
------------- complete the top Architecture code --------------
ARCHITECTURE struct OF top IS 
	-- 1. Component AdderSub Decleration
	Component AdderSub IS
		GENERIC (n : Integer := 8);
		PORT( Y_i,X_i : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
				ALUFN_i : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
				res_o : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0);
				cout_o : OUT STD_LOGIC
				);
	END Component;
	
	-- 2. Component Shifter Decleration
	Component Shifter IS
	GENERIC (n : INTEGER := 8; K : INTEGER := 3);
	PORT (
		  Y_i, X_i : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  ALUFN_i : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
		  res_o   : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		  Cout_o  : OUT STD_LOGIC
		  );
	END Component;
	
	Component logic IS
	GENERIC ( n : INTEGER := 8);
	PORT ( Y_i, X_i : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		   ALUFN_i : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
		   res_o : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0)
		   );
	END Component;
	
	-- 2. Internal Signal Decleration for Interconnections
	SIGNAL Adder_res, Shifter_res, logic_res : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	Signal carry_out_int : STD_LOGIC;
	signal final_result : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Y_adder, X_adder   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	-- Overflow detection: effective MSBs of the actual adder operands
	-- A = Y_mux: forced to 0 for neg(X) ("010"), else Y_i
	-- B = X_xor = X_mux XOR sub_cont:
	--   X_mux MSB: 0 for Y+2 ("011") and Y-2 ("100"), else X_i(n-1)
	--   sub_cont: '1' for "001","010","100", else '0'
	SIGNAL v_a_msb, v_b_msb, v_sub : STD_LOGIC;
	SIGNAL Y_logic, X_logic   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Y_shifter, X_shifter : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL shifter_cout : STD_LOGIC;
	
	BEGIN
	
	-- Component connection to the input
	-- THE AND GATE STAGE (Input Control Logic)
    -- These gates only pass data if the specific unit is selected by ALUFN(4 downto 3) [1, 5]
    
    -- Gating for Adder/Subtractor (ALUFN[4:3] = "01")
    Y_adder <= Y_i WHEN ALUFN_i(4 DOWNTO 3) = "01" ELSE (OTHERS => '0');
    X_adder <= X_i WHEN ALUFN_i(4 DOWNTO 3) = "01" ELSE (OTHERS => '0');

    -- Gating for Logic Unit (ALUFN[4:3] = "11")
    Y_logic <= Y_i WHEN ALUFN_i(4 DOWNTO 3) = "11" ELSE (OTHERS => '0');
    X_logic <= X_i WHEN ALUFN_i(4 DOWNTO 3) = "11" ELSE (OTHERS => '0');
	
	-- Gating logic for shifter (ALUFN[4:3] = "10"
	Y_shifter <= Y_i WHEN ALUFN_i(4 DOWNTO 3) = "10" ELSE (OTHERS => '0');
    X_shifter <= X_i WHEN ALUFN_i(4 DOWNTO 3) = "10" ELSE (OTHERS => '0');
	
	
	-- AdderSub (Triggered when ALUFN[4:3) = "01"
	U_AdderSub: AdderSub  -- u_adder is the instance name within the Architecture
		GENERIC MAP (n => n) -- using the n from the addersub.vhd file
		PORT MAP (Y_i => Y_adder, X_i => X_adder, ALUFN_i => ALUFN_i(2 DOWNTO 0), res_o => adder_res, cout_o => carry_out_int);	
		
			
	-- Shifter Unit (Triggered when ALUFN[4:3] = "10")
    U_Shifter: Shifter 
        GENERIC MAP (n => n, k => k)
        PORT MAP (Y_i => Y_shifter, X_i => X_shifter(n-1 DOWNTO 0), ALUFN_i => ALUFN_i(2 DOWNTO 0), res_o => shifter_res, Cout_o => shifter_cout);

    -- Logic Unit (Triggered when ALUFN[4:3] = "11")
    U_Logic: Logic 
        GENERIC MAP (n => n)
        PORT MAP (Y_i => Y_logic, X_i => X_logic, ALUFN_i => ALUFN_i(2 DOWNTO 0), res_o => logic_res);

    -- 4. Output Selection Logic (4-to-1 Mux Pattern) [7, 8]
    -- If ALUFN[4:3] is undefined, the output must be zero [8]
    final_result <= adder_res   WHEN ALUFN_i(4 DOWNTO 3) = "01" ELSE
                    shifter_res WHEN ALUFN_i(4 DOWNTO 3) = "10" ELSE
                    logic_res   WHEN ALUFN_i(4 DOWNTO 3) = "11" ELSE
                    (OTHERS => '0');

    ALUout_o <= final_result;

    -- 5. Status Flag Logic
    Nflag_o <= final_result(n-1); -- Negative bit is the MSB
	Cflag_o <= carry_out_int
      WHEN (ALUFN_i(4 DOWNTO 3) = "01" AND
           (ALUFN_i(2 DOWNTO 0) = "000" OR ALUFN_i(2 DOWNTO 0) = "001" OR
            ALUFN_i(2 DOWNTO 0) = "010" OR ALUFN_i(2 DOWNTO 0) = "011" OR
            ALUFN_i(2 DOWNTO 0) = "100")) ELSE shifter_cout
      WHEN (ALUFN_i(4 DOWNTO 3) = "10" AND
           (ALUFN_i(2 DOWNTO 0) = "000" OR ALUFN_i(2 DOWNTO 0) = "001")) ELSE '0';
    Zflag_o <= '1' WHEN final_result = (final_result'RANGE => '0') ELSE '0';

    -- sub_cont: '1' for subtract-type ops (Y-X, neg(X), Y-2)
    v_sub   <= '1' WHEN (ALUFN_i(2 DOWNTO 0) = "001" OR ALUFN_i(2 DOWNTO 0) = "010" OR
                         ALUFN_i(2 DOWNTO 0) = "100") ELSE '0';
    -- A_msb: 0 for neg(X) (Y is forced to 0 in AdderSub), else Y_i MSB
    v_a_msb <= '0' WHEN ALUFN_i(2 DOWNTO 0) = "010" ELSE Y_i(n-1);
    -- B_msb: X_mux_msb XOR sub_cont; X_mux is const 2 (MSB=0) for "011","100"
    v_b_msb <= v_sub WHEN (ALUFN_i(2 DOWNTO 0) = "011" OR ALUFN_i(2 DOWNTO 0) = "100")
               ELSE (X_i(n-1) XOR v_sub);
    -- V = (A_msb XOR S_msb) AND (B_msb XOR S_msb) for defined ops;
    -- for undefined ALUFN[2:0], fall back to original formula (ALUFN_i(0) proxy)
    Vflag_o <= (v_a_msb XOR adder_res(n-1)) AND (v_b_msb XOR adder_res(n-1))
      WHEN (ALUFN_i(4 DOWNTO 3) = "01" AND
           (ALUFN_i(2 DOWNTO 0) = "000" OR ALUFN_i(2 DOWNTO 0) = "001" OR
            ALUFN_i(2 DOWNTO 0) = "010" OR ALUFN_i(2 DOWNTO 0) = "011" OR
            ALUFN_i(2 DOWNTO 0) = "100"))
      ELSE '0';
	
END struct;	


	

