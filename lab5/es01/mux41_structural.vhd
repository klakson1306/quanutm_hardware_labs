library ieee;
use ieee.std_logic_1164.all;

entity mux41 is 
	port (A,B,C,D: in std_logic_vector(7 downto 0);
	      S:  in std_logic_vector(1 downto 0);
	      Y:  out std_logic_vector(7 downto 0));
end mux41;


architecture str of mux41 is

	component mux_2to1_behavioural is
		port (
			A: in std_logic;
			B: in std_logic;
			S: in std_logic;
			Y: out std_logic);
	end component;

	signal U1,U2: std_logic_vector(7 downto 0);

begin
	gen_mux: for i in 0 to 7 generate
		mux1: mux_2to1_behavioural
			port map(A(i),B(i),S(0),U1(i));

		mux2: mux_2to1_behavioural
			port map(C(i),D(i),S(0),U2(i));
	end generate gen_mux;
	
	gen_mux2: for i in 0 to 7 generate
		mux3: mux_2to1_behavioural
			port map(U1(i),U2(i),S(1),Y(i));
	end generate gen_mux2;

end str;

