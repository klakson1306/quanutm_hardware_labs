library ieee;
use ieee.std_logic_1164.all;

entity tb_ff is
end tb_ff;

architecture test_ff of tb_ff is

	component flipflop is
		port(
	  	D: in std_logic;
	  	CLK: in std_logic;
	  	RST: in std_logic;
	  	Q: out std_logic
		);
	end component;

	for UUT_syn: flipflop use entity work.flipflop(syn);
	for UUT_asyn: flipflop use entity work.flipflop(asyn);

	signal D_tb,Q_asyn_tb,Q_syn_tb: std_logic;
	signal CLK_tb,RST_tb: std_logic := '0';
begin
	UUT_syn: flipflop
		port map(D=>D_tb,CLK=>CLK_tb,RST=>RST_tb,Q=>Q_syn_tb);
	UUT_asyn: flipflop
		port map(D=>D_tb,CLK=>CLK_tb,RST=>RST_tb,Q=>Q_asyn_tb);

	
	CLK_tb <= not CLK_tb after 5 ns;
	-- 10 ns clock, rising edges every 5 ns -> 5,15,25,35 etc.
	stimulus: process
	begin

		D_tb <='1';
		wait for 10 ns; --q should be 1 for both

		D_tb <='0';
		wait for 4 ns;
		D_tb <='1'; --q should remain the same for both
		wait for 2 ns;-- 16 ns

		RST_tb<='1';
		wait for 2 ns;
		RST_tb<='0'; -- here the syn should not change
		wait for 2 ns; --20 ns

		RST_tb<='1';
		wait for 10 ns; --30ns
		RST_tb<='0'; -- here both Q should go 0

		D_tb<='0';
		wait for 10 ns;
		D_tb<='1';
		wait for 10 ns; --here both transitions of both Q
		D_tb<='0';

		wait;
	end process stimulus;
end test_ff;
		
		
	