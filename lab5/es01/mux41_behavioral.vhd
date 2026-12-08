library ieee;
use ieee.std_logic_1164.all;

architecture beh of mux41 is
begin
	Y <= A when S="00" else B when S="01" else C when S="10" else D when S="11";
end beh;


