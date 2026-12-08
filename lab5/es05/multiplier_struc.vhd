library ieee;
use ieee.std_logic_1164.all;

entity mul_str is
	generic (N: integer:=8);
	port(A: in std_logic_vector(N-1 downto 0);
	     B: in std_logic_vector(N-1 downto 0);
	     P: out std_logic_vector(2*N-1 downto 0)
	);
end mul_str;

architecture str of mul_str is
	component fa is
		port (
        	a: in  std_logic;
        	b: in  std_logic;
        	c_i: in  std_logic;
        	s: out std_logic;
        	c_o: out std_logic
    	);
	end component;

	--create the types for the matrices
	type matrix1 is array(0 to N-1) of std_logic_vector(N-1 downto 0);
	type matrix2 is array(0 to N-1) of std_logic_vector(N downto 0);

	--create the signals (the ANDs, the Cs, and the Ss)
	signal ps,s : matrix1;
	signal c: matrix2;

begin
	gen_ps_i: for i in 0 to N-1 generate
	gen_ps_j:   for j in 0 to N-1 generate
			ps(i)(j) <= A(j) and B(i);
	end generate gen_ps_j;
	end generate gen_ps_i;
	
	s(0) <= ps(0);
	c(0)(N) <= '0';

	gen_fa_1: for i in 1 to N-1 generate
		   c(i)(0) <= '0';
	gen_fa_2:   for j in 0 to N-2 generate
			f: fa
			   port map(a=>s(i-1)(j+1),
				    b=>ps(i)(j),
				    c_i=>c(i)(j),
				    s=>s(i)(j),
				    c_o=>c(i)(j+1)
			   );
			end generate gen_fa_2;
			f_last: fa
				port map(a=>c(i-1)(N),
					b=>ps(i)(N-1),
				    	c_i=>c(i)(N-1),
				    	s=>s(i)(N-1),
				    	c_o=>c(i)(N)
				);
		end generate gen_fa_1;
	
	gen_p: for i in 0 to N-2 generate
        P(i) <= s(i)(0);
    	end generate gen_p;

    	P(2*N-2 downto N-1) <= s(N-1);
    	P(2*N-1)<= c(N-1)(N);

end str;



