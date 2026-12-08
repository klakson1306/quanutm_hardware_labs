library IEEE;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity tb_cb_adder is
end tb_cb_adder;

architecture sim of tb_cb_adder is

    component adder_cb is
        port (a,b: in std_logic_vector(7 downto 0);
		c_in: in std_logic;
		t: out std_logic_vector(7 downto 0);
		c_out: out std_logic
		);
        end component;

        signal a_tb, b_tb: std_logic_vector(7 downto 0) := (others => '0');
        signal c_in_tb: std_logic := '0';
        signal c_out_tb: std_logic;
        signal t_tb: std_logic_vector(7 downto 0);

begin
    Carry_Bypass_Adder: adder_cb port map(a => a_tb, b => b_tb, c_in => c_in_tb, t => t_tb, c_out => c_out_tb);

    edge_cases: process
        begin
            -- CASE 1: sum between zeros
            a_tb <= "00000000"; -- 0
            b_tb <= "00000000"; -- 0
            c_in_tb <= '0';
            wait for 20 ns;
            assert (t_tb = "00000000" and c_out_tb = '0')
                report "Error1! --> 0 + 0" 
                severity error;

            -- CASE 2: Trivial sum without rest between the two blocks (15 + 16 = 31)
            a_tb <= "00001111";
            b_tb <= "00010000"; 
            c_in_tb <= '0';
            wait for 20 ns;
            assert (t_tb = "00011111" and c_out_tb = '0')
                report "Error2! --> 15 + 16" 
                severity error;

            -- CASE 3: Bypass test on block 1 (meaning BP0 = 1)
            -- a(3..0) xor b(3..0) = "1111": c_in='1' must jump automaticly to the second block
            -- 10 + 5 + 1 = 16 (00010000)
            a_tb <= "00001010";
            b_tb <= "00000101";
            c_in_tb <= '1';
            wait for 20 ns;
            assert (t_tb = "00010000" and c_out_tb = '0')
                report "Error3! --> Block 1 Bypass FAILED"
                severity error;

            -- CASE 4: TOTAL Bypass test on both blocks (meaning BP0 = BP1 = 1)
            -- a xor b = "11111111": c_in='1' goes through both the MUX to c_out
            -- 170 + 85 + 1 = 256 -> t = 00000000, c_out = '1'
            a_tb <= "10101010";
            b_tb <= "01010101"; 
            c_in_tb <= '1';
            wait for 20 ns;
            assert (t_tb = "00000000" and c_out_tb = '1')
                report "Error4! --> Total Bypass, with c_in = '1', FAILED" 
                severity error;

            -- CASE 5: Same test but setting c_in='0' (255 + 0 + 0 = 255 -> t = 11111111, c_out = '0')
            c_in_tb <= '0';
            wait for 20 ns;
            assert (t_tb = "11111111" and c_out_tb = '0')
                report "Error5! 170 + 85 with c_in=0 FAILED" 
                severity error;

            -- CASE 6: Max OVF (255 + 255 + 1 = 511 -> t = 11111111, c_out = '1')
            a_tb <= "11111111";
            b_tb <= "11111111";
            c_in_tb <= '1';
            wait for 20 ns;
            assert (t_tb = "11111111" and c_out_tb = '1')
                report "Error6! 255 + 255 + 1 FAILED" 
                severity error;

            -- End of simulation report message
            report "Simulazione completata con successo!" 
            severity note;
        wait;
    end process;

end sim;