LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;
USE work.aux_package.ALL;

ENTITY top_tb IS
END top_tb;

ARCHITECTURE behavior OF top_tb IS
    CONSTANT n : INTEGER := 8;
    CONSTANT k : INTEGER := 3;
    CONSTANT m : INTEGER := 4;
    
    SIGNAL X_i, Y_i, ALUout_o : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
    SIGNAL ALUFN_i : STD_LOGIC_VECTOR(4 DOWNTO 0);
    SIGNAL Nflag_o, Cflag_o, Zflag_o, Vflag_o : STD_LOGIC;
    
    COMPONENT top
        GENERIC (n : INTEGER := 8;
                 k : INTEGER := 3;
                 m : INTEGER := 4);
        PORT (
            X_i, Y_i : IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
            ALUFN_i : IN STD_LOGIC_VECTOR (4 DOWNTO 0);
            ALUout_o : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
            Nflag_o, Cflag_o, Zflag_o, Vflag_o : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN
    uut: top
        GENERIC MAP (n => 8, k => 3, m => 4)
        PORT MAP (
            X_i => X_i,
            Y_i => Y_i,
            ALUFN_i => ALUFN_i,
            ALUout_o => ALUout_o,
            Nflag_o => Nflag_o,
            Cflag_o => Cflag_o,
            Zflag_o => Zflag_o,
            Vflag_o => Vflag_o
        );

    process
    begin
        -- Test 1: Addition
        X_i <= "00011010"; 
        Y_i <= "01111111"; 
        ALUFN_i <= "01000"; -- Add
        wait for 50 ns;

	X_i <= "00011010"; 
        Y_i <= "11000111"; 
        ALUFN_i <= "01000"; -- Add
        wait for 50 ns;

	X_i <= "10011010"; 
        Y_i <= "11000111"; 
        ALUFN_i <= "01000"; -- Add
        wait for 50 ns;
        
        -- Test 2: Subtraction
        X_i <= "00011010"; -- 26
        Y_i <= "00000111"; -- 7
        ALUFN_i <= "01001"; -- Subtract
        wait for 50 ns;

	X_i <= "00011010"; -- 26
        Y_i <= "10000011"; -- 7
        ALUFN_i <= "01001"; -- Subtract
        wait for 50 ns;
        
        -- Test 3: Bitwise AND
        X_i <= "10101010";
        Y_i <= "11001100";
        ALUFN_i <= "11000"; -- AND operation
        wait for 50 ns;
        
        -- Test 4: Logical shift right
        X_i <= "00000010";
        Y_i <= "00000001";
        ALUFN_i <= "10000"; -- Shift right
        wait for 50 ns;
        
        -- Test 5: Logical shift left
        X_i <= "00000010";
        Y_i <= "00000001";
        ALUFN_i <= "10001"; -- Shift left
        wait for 50 ns;
        
        -- Test 6: Zero flag test
        X_i <= "00000000";
        Y_i <= "00000000";
        ALUFN_i <= "01000"; -- Add zeroes
        wait for 50 ns;

	X_i <= "00000011";
        Y_i <= "11000000";
        ALUFN_i <= "10001";
        wait for 50 ns;
        
        -- End simulation
        wait;
    end process;
END behavior;
