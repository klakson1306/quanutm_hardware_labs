library ieee;
use ieee.std_logic_1164.all;

entity tb_reg is
end tb_reg;

architecture test_reg of tb_reg is

	component reg is
		generic (N: integer:=8);
		port(
		D: in std_logic_vector(N-1 downto 0);
		RST: in std_logic;
		CLK: in std_logic;
		Q: out std_logic_vector(N-1 downto 0)
		);
	end component;
	
	for UUT_syn: reg use entity work.reg(syn);
	for UUT_asyn: reg use entity work.reg(asyn);
	
	constant N_tb: integer:=16;
	signal D_tb,Q_asyn,Q_syn: std_logic_vector(N_tb-1 downto 0);
	signal CLK_tb,RST_tb: std_logic := '0';

begin
	CLK_tb <= not CLK_tb after 5 ns;
	-- 10 ns clock, rising edges every 5 ns -> 5,15,25,35 etc.
		
	UUT_syn: reg
		generic map(N=>N_tb)
		port map(D=>D_tb,RST=>RST_tb,CLK=>CLK_tb,Q=>Q_syn);

	UUT_asyn: reg
		generic map(N=>N_tb)
		port map(D=>D_tb,RST=>RST_tb,CLK=>CLK_tb,Q=>Q_asyn);
	
	stimulus: process
	constant ZEROS : std_logic_vector(N_tb-1 downto 0) := (others => '0');
        constant ONES  : std_logic_vector(N_tb-1 downto 0) := (others => '1');
        constant PAT1  : std_logic_vector(N_tb-1 downto 0) := (0 => '1', N_tb-1 => '1', others => '0');
        constant PAT2  : std_logic_vector(N_tb-1 downto 0) := (0 => '0', N_tb-1 => '0', others => '1');
    begin
       -- initial reset
        RST_tb <= '1';
        D_tb   <= ONES;
        wait for 2 ns; -- t = 2 ns
        assert (Q_asyn = ZEROS)
            report "error: async reset failed" severity error;

        wait for 5 ns; -- t = 7 ns
        assert (Q_syn = ZEROS and Q_asyn = ZEROS)
            report "error: initial sync reset failed" severity error;

        -- load pat1 on rising edge
        RST_tb <= '0';
        D_tb   <= PAT1;
        wait for 5 ns; -- t = 12 ns
        assert (Q_syn = ZEROS and Q_asyn = ZEROS)
            report "error: output changed before rising edge" severity error;

        wait for 5 ns; -- t = 17 ns
        assert (Q_syn = PAT1 and Q_asyn = PAT1)
            report "error: pat1 load failed" severity error;

        -- ignore glitch, then load pat2
        D_tb <= ONES;
        wait for 4 ns; -- t = 21 ns
        assert (Q_syn = PAT1 and Q_asyn = PAT1)
            report "error: output changed on input glitch" severity error;

        D_tb <= PAT2;
        wait for 6 ns; -- t = 27 ns
        assert (Q_syn = PAT2 and Q_asyn = PAT2)
            report "error: pat2 load failed" severity error;

        -- short reset pulse
        RST_tb <= '1';
        wait for 4 ns; -- t = 31 ns
        assert (Q_asyn = ZEROS)
            report "error: async reset missed pulse" severity error;
        assert (Q_syn = PAT2)
            report "error: sync reset triggered without clock" severity error;

        RST_tb <= '0';
        wait for 6 ns; -- t = 37 ns
        assert (Q_syn = PAT2 and Q_asyn = PAT2)
            report "error: recovery after pulse failed" severity error;

        -- reset across rising edge
        D_tb   <= ONES;
        RST_tb <= '1';
        wait for 4 ns; -- t = 41 ns
        assert (Q_asyn = ZEROS and Q_syn = PAT2)
            report "error: reset behavior before edge wrong" severity error;

        wait for 6 ns; -- t = 47 ns
        assert (Q_asyn = ZEROS and Q_syn = ZEROS)
            report "error: sync reset failed on edge" severity error;

        -- release reset
        RST_tb <= '0';
        wait for 10 ns; -- t = 57 ns
        assert (Q_syn = ONES and Q_asyn = ONES)
            report "error: load after reset failed" severity error;

        wait;
    end process stimulus;
		
end test_reg;
