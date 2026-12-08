library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- Empty Entity : Testbench has no-pin
entity tb_multiplier is
end entity tb_multiplier;

architecture sim of tb_multiplier is
    -- Input:
    signal A_s : std_logic_vector(7 downto 0) := (others => '0');
    signal B_s : std_logic_vector(7 downto 0) := (others => '0');

    -- Output (one per behavioral and one for structural):
    signal P_beh : std_logic_vector(15 downto 0);
    signal P_str : std_logic_vector(15 downto 0);

begin
    -- 1) Behavioral:
    UUT_BEH : entity work.multiplier(behavioral)
        port map (
            A => A_s,
            B => B_s,
            P => P_beh
        );

    -- 2) Structural:
    UUT_STR : entity work.multiplier(structural)
        port map (
            A => A_s,
            B => B_s,
            P => P_str
        );

    -- Process that send stimulus and control results:
    stimuli : process
        variable expected : std_logic_vector(15 downto 0);
        variable errors   : integer := 0;
    begin
        -- 1) Simple cases: 
        A_s <= std_logic_vector(to_unsigned(3, 8));
        B_s <= std_logic_vector(to_unsigned(5, 8));
        wait for 10 ns;

        A_s <= std_logic_vector(to_unsigned(15, 8));
        B_s <= std_logic_vector(to_unsigned(10, 8));
        wait for 10 ns;

        A_s <= std_logic_vector(to_unsigned(255, 8));
        B_s <= std_logic_vector(to_unsigned(1, 8));
        wait for 10 ns;

        A_s <= std_logic_vector(to_unsigned(255, 8));
        B_s <= std_logic_vector(to_unsigned(255, 8));
        wait for 10 ns;

        -- 2) Test on all 256 x 256 = 65536 combinations:
        for i in 0 to 255 loop
            for j in 0 to 255 loop
                A_s <= std_logic_vector(to_unsigned(i, 8));
                B_s <= std_logic_vector(to_unsigned(j, 8));
                wait for 10 ns;

                -- Product at 16 bit: 
                expected := std_logic_vector(to_unsigned(i * j, 16));

                -- Control of the results: 
                if (P_beh /= expected) or (P_str /= expected) then
                    errors := errors + 1;
                    report "Errore per A=" & integer'image(i) & " B=" & integer'image(j)
                        severity error;
                end if;
            end loop;
        end loop;

        report "Simulation ended, Errors: " & integer'image(errors);
        wait; 
    end process;

end architecture sim;
