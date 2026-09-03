library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
USE work.aux_package.all;
---------------------------------------------------------
entity Shifter_tb is
	constant n      : integer := 32;
	constant k      : integer := 5;   -- k=log2(n)
	constant ROWmax : integer := 19;
end Shifter_tb;
-------------------------------------------------------------------------------
architecture rtb of Shifter_tb is
	type mem is array (0 to ROWmax) of std_logic_vector(2 downto 0);
	SIGNAL Y, X  : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL ALUFN : STD_LOGIC_VECTOR(2 DOWNTO 0);
	SIGNAL res_o : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
	SIGNAL Cout  : STD_LOGIC;
	SIGNAL Icache : mem := (
							"000","001","000","001","000","001","000","001","000","001",
							"000","001","000","001","000","001","000","001","000","001");
begin
	uut : Shifter generic map (n, k) port map (Y, X, ALUFN, res_o, Cout);

	--------- start of stimulus section ----------------------------------------
	tb_x_y : process
	begin
		x <= (others => '1');
		y <= (others => '1');
		wait for 50 ns;
		for i in 0 to 40 loop
			x <= x - 1;
			y <= y - 5;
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
