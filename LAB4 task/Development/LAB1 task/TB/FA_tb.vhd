library IEEE;
use ieee.std_logic_1164.all;
USE work.aux_package.all;
---------------------------------------------------------
entity FA_tb is
end FA_tb;
-------------------------------------------------------------------------------
architecture rtb of FA_tb is
	SIGNAL xi, yi, cin : STD_LOGIC;
	SIGNAL s, cout     : STD_LOGIC;
begin
	uut : FA port map (xi, yi, cin, s, cout);

	--------- start of stimulus section ----------------------------------------
	tb_stim : process
	begin
		-- Exhaustive test of all 8 input combinations
		xi <= '0'; yi <= '0'; cin <= '0'; wait for 100 ns;
		xi <= '0'; yi <= '0'; cin <= '1'; wait for 100 ns;
		xi <= '0'; yi <= '1'; cin <= '0'; wait for 100 ns;
		xi <= '0'; yi <= '1'; cin <= '1'; wait for 100 ns;
		xi <= '1'; yi <= '0'; cin <= '0'; wait for 100 ns;
		xi <= '1'; yi <= '0'; cin <= '1'; wait for 100 ns;
		xi <= '1'; yi <= '1'; cin <= '0'; wait for 100 ns;
		xi <= '1'; yi <= '1'; cin <= '1'; wait for 100 ns;
		wait;
	end process;

end architecture rtb;
