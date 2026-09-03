library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;

---------------------------------------------------------
entity tb is
    constant n : integer := 2;
end tb;

---------------------------------------------------------
architecture rtb of tb is
    signal rst, clk, repeat : std_logic;
    signal upperBound       : std_logic_vector(n-1 downto 0);
    signal count            : std_logic_vector(n-1 downto 0);
    signal busy             : std_logic;
begin
    -- DUT instantiation
    L0 : entity work.top
        generic map (n)
        port map (rst, clk, repeat, upperBound, count, busy);

    -- Clock: 100ns period
    gen_clk : process
    begin
        while now < 3 us loop
            clk <= '0'; wait for 50 ns;
            clk <= '1'; wait for 50 ns;
        end loop;
        wait;
    end process;

    -- Reset sequence
    gen_rst : process
    begin
        rst <= '1';
        wait for 100 ns;
        rst <= '0';
        wait for 1200 ns;
        rst <= '1'; -- Second reset
        wait for 100 ns;
        rst <= '0';
        wait;
    end process;

    -- Repeat signal change
    gen_repeat : process
    begin
        repeat <= '1';
        wait for 800 ns;
        repeat <= '0'; -- To test stop-at-upperBound behavior
        wait for 600 ns;
        repeat <= '1'; -- Re-enable counting
        wait;
    end process;

    -- upperBound changes
    gen_upperBound : process
    begin
        upperBound <= "01"; -- Start at 1
        wait for 400 ns;

        upperBound <= "11"; -- Increase to 3
        wait for 400 ns;

        upperBound <= "01"; -- Drop to 1 (while counters may be above it)
        wait for 400 ns;

        upperBound <= "10"; -- Mid value
        wait;
    end process;

end architecture rtb;
