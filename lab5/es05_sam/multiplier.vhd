library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity multiplier is
    port (
        A : in  std_logic_vector(7 downto 0);
        B : in  std_logic_vector(7 downto 0);
        P : out std_logic_vector(15 downto 0)
    );
end entity multiplier;

architecture behavioral of multiplier is
begin
    P <= std_logic_vector(unsigned(A) * unsigned(B));
end architecture behavioral;

architecture structural of multiplier is

    --Creating all the variables:
    --Creating the matrix that contains the 64 combinations of and:
    type matrix_comb is array (0 to 7) of std_logic_vector(7 downto 0);
    signal pp : matrix_comb;
    signal s  : matrix_comb;
    --op_a is the modified first added, in which we add the bit c
    signal op_a : matrix_comb;
    --for the carry-out (is the bit to add with & to the right of the first addend of the adder)
    signal c : std_logic_vector(7 downto 0);

begin
    --Filling the matrix:
    GEN_ROW : for i in 0 to 7 generate
        GEN_COL : for j in 0 to 7 generate
            pp(i)(j) <= A(j) and B(i);
        end generate GEN_COL;
    end generate GEN_ROW;

    --Starting:
    s(0) <= pp(0);
    c(0) <= '0';

    --Inserting all the 7 adders:
    GEN_ADD : for k in 1 to 7 generate
        op_a(k) <= c(k - 1) & s(k - 1)(7 downto 1);
        ADD_K : entity work.adder_8bit(Structural)
            port map (
                A    => op_a(k),
                B    => pp(k)(7 downto 0),
                Cin  => '0',
                S    => s(k),
                Cout => c(k)
            );
    end generate GEN_ADD;

    --Collecting all the first bit (bit at the right) of all the string s: Together they'll be our result
    GEN_P : for k in 0 to 6 generate
        P(k) <= s(k)(0);
    end generate GEN_P;

    --last 7 bit are the entire line s7
    P(14 downto 7) <= s(7)(7 downto 0);
    --last bit is the last carry c7
    P(15) <= c(7);

end architecture structural;
 
