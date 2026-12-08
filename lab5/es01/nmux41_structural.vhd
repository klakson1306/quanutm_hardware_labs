library ieee;
use ieee.std_logic_1164.all;

entity nmux41 is 
	generic (N: integer:=8);
	port (A,B,C,D: in std_logic_vector(N-1 downto 0);
	      S:  in std_logic_vector(1 downto 0);
	      Y:  out std_logic_vector(N-1 downto 0));
end nmux41;

architecture str of nmux41 is
	component mux_2to1_behavioural is
		port (
			A: in std_logic;
			B: in std_logic;
			S: in std_logic;
			Y: out std_logic);
	end component;

	signal U1,U2: std_logic_vector(N-1 downto 0);

begin
	gen_mux: for i in 0 to N-1 generate
		mux1: mux_2to1_behavioural
			port map(A(i),B(i),S(0),U1(i));

		mux2: mux_2to1_behavioural
			port map(C(i),D(i),S(0),U2(i));

		mux3: mux_2to1_behavioural
			port map(U1(i),U2(i),S(1),Y(i));
	end generate gen_mux;
end str;
