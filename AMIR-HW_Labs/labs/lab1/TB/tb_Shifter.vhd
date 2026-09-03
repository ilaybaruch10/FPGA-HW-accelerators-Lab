LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.ALL;

ENTITY Shifter_tb IS
END Shifter_tb;

ARCHITECTURE behavior OF Shifter_tb IS
    CONSTANT n : INTEGER := 8;
    CONSTANT k : INTEGER := 3;
    
    SIGNAL x, y, res : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
    SIGNAL dir : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL carry_out : STD_LOGIC;

    COMPONENT Shifter
        GENERIC (n : INTEGER := 8;
                 k : INTEGER := 3);
        PORT (
            x, y : IN STD_LOGIC_VECTOR(n-1 DOWNTO 0);
            dir : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            carry_out : OUT STD_LOGIC;
            res : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0)
        );
    END COMPONENT;

BEGIN
    uut: Shifter
        GENERIC MAP (n => 8, k => 3)
        PORT MAP (
            x => x,
            y => y,
            dir => dir,
            carry_out => carry_out,
            res => res
        );

    process
    begin
        -- Test 1: Logical shift left (dir = 000)
        x <= "00000011";
        y <= "10101010";
        dir <= "000";
        wait for 50 ns;

	x <= "00000010";
        y <= "10101010";
        dir <= "000";
        wait for 50 ns;

	x <= "00000000";
        y <= "10101010";
        dir <= "000";
        wait for 50 ns;

        -- Test 2: Logical shift right (dir = 001)
        x <= "00000100";
        y <= "11001100";
        dir <= "001";
        wait for 50 ns;

	x <= "00000011";
        y <= "10101010";
        dir <= "001";
        wait for 50 ns;
        
        -- End simulation
        wait;
    end process;
END behavior;
