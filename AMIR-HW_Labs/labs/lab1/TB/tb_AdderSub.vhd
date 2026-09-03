LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE work.aux_package.ALL;

ENTITY AdderSub_tb IS
END AdderSub_tb;

ARCHITECTURE behavior OF AdderSub_tb IS
    CONSTANT n : INTEGER := 8;

    SIGNAL x, y, result : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
    SIGNAL alufn : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL carry_out : STD_LOGIC;

    -- Component declaration for the AdderSub
    COMPONENT AdderSub
        GENERIC (n : INTEGER := 8);
        PORT (
            x, y : IN STD_LOGIC_VECTOR(n-1 DOWNTO 0);
            alufn : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            result : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0);
            carry_out : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN
    -- Instantiate the AdderSub component
    uut: AdderSub
        GENERIC MAP (n => 8)
        PORT MAP (
            x => x,
            y => y,
            alufn => alufn,
            result => result,
            carry_out => carry_out
        );

    -- Test process
    process
    begin
        -- Test 1: Add (ALUFN = "000")
        x <= "00011110"; 
        y <= "11101111"; 
        alufn <= "000";  -- Add operation
        wait for 50 ns;


	x <= "00011110"; 
        y <= "00101111"; 
        alufn <= "000";  -- Add operation
        wait for 50 ns;
	
        x <= "10011010"; 
        y <= "10000111"; 
        alufn <= "000";  -- Add operation
        wait for 50 ns;

        x <= "10011010"; 
        y <= "10000111"; 
        alufn <= "000";  -- Add operation
        wait for 50 ns;
        
        -- Test 2: Subtract (ALUFN = "001")
        x <= "00011010"; 
        y <= "00000111"; 
        alufn <= "001";  -- Subtract operation
        wait for 50 ns;

	x <= "00011010"; 
        y <= "01000111"; 
        alufn <= "001";  -- Subtract operation
        wait for 50 ns;

	x <= "00111010"; 
        y <= "10000111"; 
        alufn <= "001";  -- Subtract operation
        wait for 50 ns;


        -- Test 3: neg (ALUFN = "010")
        x <= "11001100"; 
        y <= "00101010"; 
        alufn <= "010";  
        wait for 50 ns;

	x <= "11001100"; 
        y <= "10101010"; 
        alufn <= "010";  
        wait for 50 ns;
        
        -- Test 4: and one (ALUFN = "011")
        x <= "11001100"; 
        y <= "10101010"; 
        alufn <= "011";  
        wait for 50 ns;

	x <= "11001100"; 
        y <= "11111111"; 
        alufn <= "011";  
        wait for 50 ns;

	x <= "11001100"; 
        y <= "01111111"; 
        alufn <= "011";  
        wait for 50 ns;

        
        -- Test 5: minus one (ALUFN = "100")
        x <= "11001100"; 
        y <= "10101010"; 
        alufn <= "100";  
        wait for 50 ns;

	x <= "11001100"; 
        y <= "00000000"; 
        alufn <= "100";  
        wait for 50 ns;

	x <= "11001100"; 
        y <= "00001010"; 
        alufn <= "100";  
        wait for 50 ns;

        
        -- End simulation
        wait;
    end process;
END behavior;
