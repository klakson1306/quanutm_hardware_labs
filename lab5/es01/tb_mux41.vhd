library ieee;
use ieee.std_logic_1164.all;

entity tb_mux41 is
end tb_mux41;

architecture test of tb_mux41 is

	component mux41 is
		port (A,B,C,D: in std_logic_vector(7 downto 0);
	              S:  in std_logic_vector(1 downto 0);
	      		Y:  out std_logic_vector(7 downto 0));
	end component;
	
	for UUT_beh : mux41 use entity work.mux41(beh);
    	for UUT_str : mux41 use entity work.mux41(str);
	signal A_tb,B_tb,C_tb,D_tb: std_logic_vector(7 downto 0);
	signal Y_tb_beh,Y_tb_str: std_logic_vector(7 downto 0);
	signal S_tb: std_logic_vector(1 downto 0);

begin
	UUT_beh: mux41
		port map(A_tb,B_tb,C_tb,D_tb,S_tb,Y_tb_beh);
	UUT_str: mux41
		port map(A_tb,B_tb,C_tb,D_tb,S_tb,Y_tb_str);

	A_tb <= "10010111";
	B_tb <= "11111111";
	C_tb <= "00000000";
	D_tb <= "11110000";
	
	stimulus: process
	begin
		S_tb <= "00";
		wait for 10 ns;
		assert(Y_tb_beh = A_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		assert(Y_tb_str = A_tb)
		   report "ERROR: structural mux output is wrong"
                   severity error;
		S_tb <= "01";
		wait for 10 ns;
		assert(Y_tb_str = B_tb)
		   report "ERROR: structural mux output is wrong"
                   severity error;
		assert(Y_tb_beh = B_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		S_tb <= "10";
		wait for 10 ns;
		assert(Y_tb_beh = C_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		assert(Y_tb_str = C_tb)
		   report "ERROR: structural mux output is wrong"
                   severity error;
		S_tb <= "11";
		wait for 10 ns;
		assert(Y_tb_beh = D_tb)
		   report "ERROR: behavioural mux output is wrong"
                   severity error;
		assert(Y_tb_str = D_tb)
		   report "ERROR: structural mux output is wrong"
                   severity error;
	end process stimulus;
end test;
