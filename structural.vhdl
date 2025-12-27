library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- 1-bit Full Adder Entity
entity full_adder is
  port (
    a    : in  std_logic;  -- 1-bit input A
    b    : in  std_logic;  -- 1-bit input B
    cin  : in  std_logic;  -- carry-in
    sum  : out std_logic;  -- sum output
    cout : out std_logic   -- carry-out
  );
end entity;

-- 1-bit Full Adder Architecture
library ieee;
use ieee.std_logic_1164.all;

architecture rtl of full_adder is
begin
  -- Sum is XOR of inputs and carry-in
  sum  <= a xor b xor cin;
  -- Carry-out occurs if two or more inputs are '1'
  cout <= (a and b) or (a and cin) or (b and cin);
end architecture;

-- N-bit Ripple-Carry Adder (Structural)
library ieee;
use ieee.std_logic_1164.all;

entity nbit_adder_struc is
  generic ( N : integer := 4 );  -- Bit width (default = 4)
  port (
    A    : in  std_logic_vector(N-1 downto 0); -- N-bit input A
    B    : in  std_logic_vector(N-1 downto 0); -- N-bit input B
    Cin  : in  std_logic;                      -- carry-in
    Sum  : out std_logic_vector(N-1 downto 0); -- N-bit sum output
    Cout : out std_logic                       -- carry-out
  );
end entity;

-- Architecture: Structural Connection of N Full Adders
architecture structural of nbit_adder_struc is
  -- Declare full_adder component
  component full_adder
    port (
      a    : in  std_logic;
      b    : in  std_logic;
      cin  : in  std_logic;
      sum  : out std_logic;
      cout : out std_logic
    );
  end component;

  -- Internal carry signals (N+1 wide: c(0) = Cin, c(N) = final Cout)
  signal c : std_logic_vector(N downto 0);
begin
  -- Assign initial carry-in
  c(0) <= Cin;

  -- Generate N instances of full_adder
  gen_add: for i in 0 to N-1 generate
    fa_i: full_adder
      port map (
        a    => A(i),
        b    => B(i),
        cin  => c(i),
        sum  => Sum(i),
        cout => c(i+1)   -- connect to next stage carry
      );
  end generate;

  -- Final carry-out comes from c(N), not c(N-1)
  Cout <= c(N);
end architecture;
