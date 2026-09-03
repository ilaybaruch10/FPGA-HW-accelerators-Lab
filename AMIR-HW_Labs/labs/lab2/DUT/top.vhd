LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE work.aux_package.all;
------------------------------------------------------------------
entity top is
	generic ( n : positive := 8 ); 
	port( rst_i, clk_i, repeat_i : in std_logic;
		  upperBound_i : in std_logic_vector(n-1 downto 0);
		  count_o : out std_logic_vector(n-1 downto 0);
		  busy_o : out std_logic);
end top;
------------------------------------------------------------------
architecture arc_sys of top is
	signal cnt_fast_q : std_logic_vector(n-1 downto 0);
	signal control_w : std_logic_vector (1 downto 0);
	signal cnt_slow_q : std_logic_vector(n-1 downto 0);
	
	
begin
	----------------------------------------------------------------
	----------------------- fast counter process -------------------
	----------------------------------------------------------------
	proc1 : process(clk_i,rst_i)
	begin
		if (rst_i ='1') then
			cnt_fast_q <= (others=>'0');
		elsif (clk_i'EVENT and clk_i ='1' ) then 
			if control_w = "11" then cnt_fast_q <= (others=>'0');
			elsif control_w = "01" then cnt_fast_q <= cnt_fast_q + 1;
			end if;
		end if;
	
	end process;
	----------------------------------------------------------------
	---------------------- slow counter process --------------------
	----------------------------------------------------------------
	proc2 : process(clk_i,rst_i)
	begin
		if (rst_i ='1') then
			cnt_slow_q <= (others=>'0');
		elsif (clk_i'EVENT and clk_i ='1') then
			if (control_w = "11" and cnt_slow_q < upperBound_i) then cnt_slow_q <= cnt_slow_q +1;
			elsif (control_w = "11" and cnt_slow_q >= upperBound_i) then cnt_slow_q <= (others=>'0');
			end if;
		end if;

	end process;
	---------------------------------------------------------------
	--------------------- combinational part ----------------------
	---------------------------------------------------------------
	count_o <= cnt_fast_q;
	control_w(1) <= '1' when cnt_fast_q = cnt_slow_q else
		      '0';
	control_w(0) <= '0' when ((cnt_fast_q = cnt_slow_q) and (cnt_slow_q >= upperBound_i) and (repeat_i = '0')) else
		      '1';
	busy_o     <= '0' when ((cnt_fast_q = cnt_slow_q) and (cnt_slow_q >= upperBound_i) and (repeat_i = '0')) else
		      '1';
	----------------------------------------------------------------
end arc_sys;







