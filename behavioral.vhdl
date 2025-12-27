Import standard IEEE libraries
library ieee;
use ieee.std_logic_1164.all;   -- For std_logic and std_logic_vector
use ieee.numeric_std.all;      -- For arithmetic operations on unsigned/signed

-- Entity declaration for an N-bit adder
entity nbit_adder_str is
  generic ( N : positive := 16 );  -- Generic parameter: bit width of the adder (default = 16 bits)
  port (
    A    : in  std_logic_vector(N-1 downto 0); -- First N-bit input
    B    : in  std_logic_vector(N-1 downto 0); -- Second N-bit input
    Cin  : in  std_logic;                      -- Carry input (1 bit)
    Sum  : out std_logic_vector(N-1 downto 0); -- N-bit sum output
    Cout : out std_logic                       -- Carry out (1 bit)
  );
end entity;

-- Architecture definition: behavioral/RTL description
architecture rtl of nbit_adder_str is
begin
  -- Process is sensitive to changes in inputs A, B, and Cin
  process (A, B, Cin)
    -- Declare temporary variables
    variable tmp  : unsigned(N downto 0); -- Stores result with one extra bit for final carry
    variable cinv : unsigned(N downto 0); -- Used to extend Cin into (N+1)-bit format
  begin
    -- Initialize cinv to all zeros
    cinv := (others => '0');
    -- Place Cin in the least significant bit position
    cinv(0) := Cin;

    -- Perform addition: zero-extended A + zero-extended B + Cin
    tmp := ('0' & unsigned(A)) + ('0' & unsigned(B)) + cinv;

    -- Assign lower N bits of result to Sum
    Sum  <= std_logic_vector(tmp(N-1 downto 0));
    -- Assign the MSB (carry bit) to Cout
    Cout <= tmp(N);
  end process;
end architecture;
