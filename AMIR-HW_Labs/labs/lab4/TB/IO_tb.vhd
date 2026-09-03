library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use work.aux_package.all;

entity tb_io_top is
end entity;

architecture sim of tb_io_top is
    signal clk      : std_logic := '0';
    signal KEY0     : std_logic := '1';
    signal KEY1     : std_logic := '1';
    signal KEY2     : std_logic := '1';
    signal KEY3     : std_logic := '1';
    signal SW_vec   : std_logic_vector(9 downto 0) := (others => '0');
    signal HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : std_logic_vector(6 downto 0);
    signal LEDS_vector  : std_logic_vector(9 downto 0);
    signal PWMout   : std_logic;

    constant clk_period : time := 20 ns;


begin
    -- DUT
    uut: interface  GENERIC map(7,16,10) port map (
        clk => clk,
        KEY0 => KEY0,
        KEY1 => KEY1,
        KEY2 => KEY2,
        KEY3 => KEY3,
        SW_i => SW_vec,
        HEX0 => HEX0,
        HEX1 => HEX1,
        HEX2 => HEX2,
        HEX3 => HEX3,
        HEX4 => HEX4,
        HEX5 => HEX5,
        LEDs => LEDS_vector,
        GPIO_9 => PWMout
    );

    -- Clock
    clk_process: process
    begin
        while now < 5 ms loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    -- Stimulus
    stim_proc: process
    begin
        ----------------------------------
        -- Reset
        ----------------------------------
        KEY3 <= '1'; wait for 10 ns;
        KEY3 <= '0'; wait for 20 ns;  -- לחיצה
        KEY3 <= '1'; wait for 100 ns; -- שחרור

        ----------------------------------
        -- Load Y = 0x010F
        ----------------------------------
        -- low part
        SW_vec(9) <= '0';                  -- SW9 = 0 (low)
        SW_vec(7 downto 0) <= "00001111";  -- 0x0F
        KEY0 <= '1'; wait for 10 ns;
        KEY0 <= '0'; wait for 10 ns;
        KEY0 <= '1'; wait for 20 ns;

        -- high part
        SW_vec(9) <= '1';                  -- SW9 = 1 (high)
        SW_vec(7 downto 0) <= "00000001";  -- 0x01
        KEY0 <= '1'; wait for 10 ns;
        KEY0 <= '0'; wait for 10 ns;
        KEY0 <= '1'; wait for 20 ns;

        ----------------------------------
        -- Load X = 0x0002
        ----------------------------------
        -- low part
        SW_vec(9) <= '0';
        SW_vec(7 downto 0) <= "00000010";  -- 0x02
        KEY1 <= '1'; wait for 10 ns;
        KEY1 <= '0'; wait for 10 ns;
        KEY1 <= '1'; wait for 20 ns;

        -- high part
        SW_vec(9) <= '1';
        SW_vec(7 downto 0) <= "00000000";  -- 0x00
        KEY1 <= '1'; wait for 10 ns;
        KEY1 <= '0'; wait for 10 ns;
        KEY1 <= '1'; wait for 20 ns;

        ----------------------------------
        -- Set ALUFN = 8 → Y + X
        ----------------------------------
        SW_vec(7 downto 0) <= "00010000";  -- ALUFN =  (shl)
        KEY2 <= '1'; wait for 10 ns;
        KEY2 <= '0'; wait for 10 ns;
        KEY2 <= '1'; wait for 20 ns;

        ----------------------------------
        -- Enable ALU calculation
        ----------------------------------
        SW_vec(8) <= '1'; -- enable bit

        wait for 500 ns;

        ----------------------------------
        -- PWM MODE2 (toggle)
        ----------------------------------
        SW_vec(7 downto 0) <= "00000010";  -- ALUFN = 2
        KEY2 <= '1'; wait for 10 ns;
        KEY2 <= '0'; wait for 10 ns;
        KEY2 <= '1';

        wait for 1 us;

        ----------------------------------
        wait;
    end process;
end sim;