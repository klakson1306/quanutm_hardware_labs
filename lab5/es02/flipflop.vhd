library ieee;
use ieee.std_logic_1164.all;

entity flipflop is
	port(
	  D: in std_logic;
	  CLK: in std_logic;
	  RST: in std_logic;
	  Q: out std_logic
	);

end flipflop;


architecture asyn of flipflop is
begin
	process(CLK,RST)
	begin
	  if RST='1' then
		Q<='0';
	  elsif rising_edge(CLK)then
		Q<=D;
	  end if;
	end process;
end asyn;

architecture syn of flipflop is
begin
	process(CLK)
	begin
	if rising_edge(CLK) then
		if RST='1' then
			Q<='0';
		else
			Q<=D;
		end if;
	end if;
	end process;
end syn;
	  

