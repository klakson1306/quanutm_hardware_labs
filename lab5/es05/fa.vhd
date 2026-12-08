library ieee;
use ieee.std_logic_1164.all;

entity fa is
    port (
        a: in  std_logic;
        b: in  std_logic;
        c_i: in  std_logic;
        s: out std_logic;
        c_o: out std_logic
    );
end fa;

architecture dataflow of fa is
begin
    s   <= a xor b xor c_i;
    c_o <= (a and b) or (c_i and (a xor b));
end dataflow;