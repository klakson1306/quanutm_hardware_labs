library ieee;
use ieee.std_logic_1164.all;
use std.textio.all;
use ieee.std_logic_textio.all;

entity tb_mul is
end tb_mul;

architecture test of tb_mul is

    constant N_tb : integer := 8;

    component mul_str is
        generic (N : integer := 8);
        port (
            A : in  std_logic_vector(N-1 downto 0);
            B : in  std_logic_vector(N-1 downto 0);
            P : out std_logic_vector(2*N-1 downto 0)
        );
    end component;

    component mul_beh is
        generic (N : integer := 8);
        port (
            A : in  std_logic_vector(N-1 downto 0);
            B : in  std_logic_vector(N-1 downto 0);
            P : out std_logic_vector(2*N-1 downto 0)
        );
    end component;

    signal A_tb, B_tb   : std_logic_vector(N_tb-1 downto 0) := (others => '0');
    signal P_str, P_beh : std_logic_vector(2*N_tb-1 downto 0);

    file input_file  : text open read_mode  is "input_data.txt";
    file output_file : text open write_mode is "output_data.txt";

begin

    UUT_str: mul_str
        generic map (N => N_tb)
        port map (A => A_tb, B => B_tb, P => P_str);

    UUT_beh: mul_beh
        generic map (N => N_tb)
        port map (A => A_tb, B => B_tb, P => P_beh);

    stimulus: process
        variable line_in  : line;
        variable line_out : line;
        variable v_a, v_b : std_logic_vector(N_tb-1 downto 0);
    begin
        while not endfile(input_file) loop
            readline(input_file, line_in);
            next when line_in'length = 0;

            read(line_in, v_a);
            read(line_in, v_b);

            A_tb <= v_a;
            B_tb <= v_b;
            wait for 10 ns;

            assert (P_str = P_beh)
                report "error: structural and behavioral mismatch"
                severity error;

            -- write the results on the same ine
            write(line_out, P_str);
            write(line_out, string'(" "));
            write(line_out, P_beh);
            writeline(output_file, line_out);
        end loop;

        file_close(input_file);
        file_close(output_file);
        wait;
    end process stimulus;

end test;