LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;

ENTITY Logic_tb IS
END Logic_tb;

ARCHITECTURE behavior OF Logic_tb IS
    CONSTANT n : INTEGER := 8;
    
    SIGNAL x, y, res : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
    SIGNAL alufn : STD_LOGIC_VECTOR(2 DOWNTO 0);
    
    COMPONENT Logic
        GENERIC (n : INTEGER := 8);
        PORT (
            x, y : IN STD_LOGIC_VECTOR(n-1 DOWNTO 0);
            alufn : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            res : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0)
        );
    END COMPONENT;

BEGIN
    uut: Logic
        GENERIC MAP (n => 8)
        PORT MAP (
            x => x,
            y => y,
            alufn => alufn,
            res => res
        );
    
    process
    begin
        -- Test 1: NOT y
        x <= "00000000";
        y <= "10101010";
        alufn <= "000";
        wait for 50 ns;
        
        -- Test 2: OR
        x <= "11001100";
        y <= "10101010";
        alufn <= "001";
        wait for 50 ns;
        
        -- Test 3: AND
        x <= "11001100";
        y <= "10101010";
        alufn <= "010";
        wait for 50 ns;
        
        -- Test 4: XOR
        x <= "11001100";
        y <= "10101010";
        alufn <= "011";
        wait for 50 ns;
        
        -- Test 5: NOR
        x <= "11001100";
        y <= "10101010";
        alufn <= "100";
        wait for 50 ns;
        
        -- Test 6: NAND
        x <= "11001100";
        y <= "10101010";
        alufn <= "101";
        wait for 50 ns;
        
        -- Test 7: XNOR
        x <= "11001100";
        y <= "10101010";
        alufn <= "111";
        wait for 50 ns;
        
        -- End simulation
        wait;
    end process;
END behavior;

