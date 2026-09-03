LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE work.aux_package.all;
--------------------------------------------------------------
entity top is
	generic (
		n : positive := 8 ;
		m : positive := 7 ;
		k : positive := 3
	); -- where k=log2(m+1)
	port(
		rst,ena,clk : in std_logic;
		x : in std_logic_vector(n-1 downto 0);
		DetectionCode : in integer range 0 to 3;
		detector : out std_logic
	);
end top;
------------- complete the top Architecture code --------------
architecture arc_sys of top is
	signal x_reg1    : std_logic_vector(n-1 downto 0);
	signal x_reg0    : std_logic_vector(n-1 downto 0);
	signal b_adder   : std_logic_vector(n-1 downto 0);
	signal diff      : std_logic_vector(n-1 downto 0);
	signal diff_cout : std_logic;
	signal valid     : std_logic;
begin
	-- Process1: Two-sample shift register (x[j-1], x[j-2])
	process(clk, rst)
	begin
		if rst='1' then
			x_reg1 <= (others => '0');
			x_reg0 <= (others => '0');
		elsif clk'event and clk='1' then
			if ena='1' then
				x_reg0 <= x_reg1;
				x_reg1 <= x;
			end if;
		end if;
	end process;

	-- Adder instantiation: diff = x_reg1 - x_reg0 = x_reg1 + NOT(x_reg0) + 1
	b_adder <= not x_reg0;
	U_Adder: Adder generic map(length => n)
		port map(a => x_reg1, b => b_adder, cin => '1', s => diff, cout => diff_cout);

	-- Process2: Condition check (combinational)
	valid <= '1' when diff = DetectionCode + 1 else '0';

	-- Process3: Consecutive valid counter and detector output
	process(clk, rst)
		variable count : integer range 0 to m;
	begin
		if rst='1' then
			count    := 0;
			detector <= '0';
		elsif clk'event and clk='1' then
			if ena='1' then
				if valid='1' then
					if count < m then
						count := count + 1;
					end if;
				else
					count := 0;
				end if;
				if count = m then
					detector <= '1';
				else
					detector <= '0';
				end if;
			end if;
		end if;
	end process;
end arc_sys;







