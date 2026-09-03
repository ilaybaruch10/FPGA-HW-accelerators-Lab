LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.aux_package.all;

-- Generic Shifter Entity
ENTITY Shifter IS
  GENERIC (
    n : INTEGER := 8;      -- data width
    k : INTEGER := 3       -- number of shift stages (log2(n))
  );
  PORT (
    x, y       : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);     -- x contains shift amount in bits [k-1:0], y is data
    dir        : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);       -- direction: "000" = left, "001" = right
    carry_out  : OUT STD_LOGIC;
    res        : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0)
  );
END Shifter;

-- Architecture
ARCHITECTURE Shifter OF Shifter IS
  SUBTYPE vector IS STD_LOGIC_VECTOR(n + 4 - 1 DOWNTO 0); -- extra bits for shifting
  TYPE matrix IS ARRAY (k DOWNTO 0) OF vector;
  SIGNAL row : matrix;
BEGIN

  -- Initial load based on direction
  first : FOR i IN 0 TO n-1 GENERATE
    row(0)(i) <= y(i) WHEN dir = "000" ELSE
                 y(n-1-i) WHEN dir = "001" ELSE
                 '0';
  END GENERATE;

  -- Zero padding for higher bits in row(0)
  zeros : FOR i IN n TO n+3 GENERATE
    row(0)(i) <= '0';
  END GENERATE;

  -- Shift stages based on x(j-1)
  shift : FOR j IN 1 TO k GENERATE
    row(j) <= row(j-1)(11 DOWNTO 9) & row(j-1)(8-2**(j-1) DOWNTO 0) & ((2**(j-1)) - 1 downto 0 => '0') WHEN x(j-1) = '1' ELSE
              row(j-1);
  END GENERATE;

  -- Assign final result, reverse if dir = "001" (right shift)
  backinv : FOR i IN 0 TO n-1 GENERATE
    res(i) <= row(k)(i) WHEN dir = "000" ELSE
              row(k)(n-1-i) WHEN dir = "001" ELSE
              '0';
  END GENERATE;

  -- Carry out is bit just above MSB
  carry_out <= row(k)(n);

END Shifter;
