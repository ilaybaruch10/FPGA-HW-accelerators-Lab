library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
---------------------------------------------------------
entity tb is
	constant n : integer := 8;
end tb;
---------------------------------------------------------
-- Edge cases tested:
--  EC1: rst fires mid-sequence (count~3, DC=0) -> counter resets, no detection
--  EC2: ena toggles off mid-build (DC=1) -> stale diff breaks run, detection delayed
--  EC3: normal full detection for DC=2 and DC=3 after edge-case phases
---------------------------------------------------------
architecture rtb of tb is
	SIGNAL rst,ena,clk : std_logic;
	SIGNAL x : std_logic_vector(n-1 downto 0);
	SIGNAL DetectionCode : integer range 0 to 3;
	SIGNAL detector : std_logic;
begin
	L0 : top generic map (8,7,3) port map(rst,ena,clk,x,DetectionCode,detector);

	------------ start of stimulus section --------------
	gen_clk : process
	begin
		clk <= '0';
		wait for 50 ns;
		clk <= not clk;
		wait for 50 ns;
	end process;

	gen_x : process
		variable j : integer := 0;
	begin
		x <= (others => '0');
		DetectionCode <= j;
		for i in 0 to 11 loop
			wait for 100 ns;
			x <= x+j+1;
		end loop;
		j := j+1;
	end process;

	gen_rst : process
	begin
		rst <='1','0' after 100 ns;      -- EC1: initial reset
		wait for 650 ns;
		rst <='1','0' after 100 ns;      -- EC1: mid-sequence rst (count~3, DC=0)
		wait;
	end process;

	gen_ena : process
	begin
		ena <='0','1' after 200 ns;
		wait for 1300 ns;
		ena <='0','1' after 200 ns;      -- EC2: brief disable breaks DC=1 count build
		wait;
	end process;

end architecture rtb;
