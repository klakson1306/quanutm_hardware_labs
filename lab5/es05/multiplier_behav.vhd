library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mul_beh is
    generic (N : integer := 8);
    port (
        A : in  std_logic_vector(N-1 downto 0);
        B : in  std_logic_vector(N-1 downto 0);
        P : out std_logic_vector(2*N-1 downto 0)
    );
end mul_beh;

architecture beh of mul_beh is
begin
    P <= std_logic_vector(unsigned(A) * unsigned(B));
end beh;

