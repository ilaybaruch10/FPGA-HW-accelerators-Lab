library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
---------------------------------------------------------
entity AdderSub_tb is
	constant n      : integer := 8;
	constant ROWmax : integer := 16;
end AdderSub_tb;
-------------------------------------------------------------------------------
architecture rtb of AdderSub_tb is
	type mem is array (0 to ROWmax) of std_logic_vector(2 downto 0);
	SIGNAL Y, X   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL ALUFN  : STD_LOGIC_VECTOR(2 DOWNTO 0);
	SIGNAL res_o  : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL cout_o : STD_LOGIC;
	SIGNAL Icache : mem := (
							"000","001","010","011","100","000","001","010","011","100",
							"000","001","010","011","100","000","001");
begin
	uut : AdderSub generic map (n) port map (Y, X, ALUFN, res_o, cout_o);

	--------- start of stimulus section ----------------------------------------
	tb_x_y : process
	begin
		x <= (others => '1');
		y <= (others => '1');
		wait for 50 ns;
		for i in 0 to 40 loop
			x <= x - 7;
			y <= y - 3;
			wait for 50 ns;
		end loop;
		wait;
	end process;


	tb_ALUFN : process
	begin
		ALUFN <= (others => '0');
		for i in 0 to ROWmax loop
			ALUFN <= Icache(i);
			wait for 100 ns;
		end loop;
		wait;
	end process;

end architecture rtb;
