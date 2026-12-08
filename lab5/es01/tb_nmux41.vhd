library ieee;
use ieee.std_logic_1164.all;

entity tb_nmux41 is
end tb_nmux41;

architecture test of tb_nmux41 is
	
	constant N_tb: integer:=16;
	component nmux41 is
		generic (N: integer:=8);
		port (A,B,C,D: in std_logic_vector(N-1 downto 0);
	      		S:  in std_logic_vector(1 downto 0);
	      		Y:  out std_logic_vector(N-1 downto 0));
	end component;

	signal A_tb,B_tb,C_tb,D_tb,Y_tb: std_logic_vector(N_tb-1 downto 0);
	signal S_tb: std_logic_vector(1 downto 0);

begin
	UUT: nmux41
	generic map(N => N_tb)
	port map(A_tb,B_tb,C_tb,D_tb,S_tb,Y_tb);

	A_tb <= (others => '0');
	B_tb <= (others => '1');
	C_tb <= (0=>'1', others => '0');
	D_tb <= (1=>'0', others => '1');

	stimulus: process
	begin
		S_tb <= "00";
		wait for 10 ns;
		assert(Y_tb = A_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		S_tb <= "01";
		wait for 10 ns;
		assert(Y_tb = B_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		S_tb <= "10";
		wait for 10 ns;
		assert(Y_tb = C_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		S_tb <= "11";
		wait for 10 ns;
		assert(Y_tb = D_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
	end process stimulus;
end test;
