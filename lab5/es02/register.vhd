library ieee;
use ieee.std_logic_1164.all;
-- generalized n-bit register, for the fixed 8-bit required the only changes are
-- inside the definitions of the logic vectors and in the loops (7 downto 0)
entity reg is
	generic (N: integer:=8);
	port(
		D: in std_logic_vector(N-1 downto 0);
		RST: in std_logic;
		CLK: in std_logic;
		Q: out std_logic_vector(N-1 downto 0)
	);

end reg;

architecture syn of reg is
begin

	gen_reg_syn: for i in 0 to N-1 generate
		ff_i: entity work.flipflop(syn)
			port map(
				D=>D(i),
				CLK=>CLK,
				RST=>RST,
				Q=>Q(i)
				);
	end generate gen_reg_syn;
end syn;

architecture asyn of reg is
begin

	gen_reg_asyn: for i in 0 to N-1 generate
		ff_i: entity work.flipflop(asyn)
			port map(
				D=>D(i),
				CLK=>CLK,
				RST=>RST,
				Q=>Q(i)
				);
	end generate gen_reg_asyn;
end asyn;


