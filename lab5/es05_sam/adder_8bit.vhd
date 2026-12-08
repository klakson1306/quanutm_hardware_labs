library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- Entity of the 8-bit Adder
entity adder_8bit is
    port (
        A    : in  std_logic_vector(7 downto 0);
        B    : in  std_logic_vector(7 downto 0);
        Cin  : in  std_logic;
        S    : out std_logic_vector(7 downto 0);
        Cout : out std_logic
    );
end entity adder_8bit;

architecture Behavioral of adder_8bit is
    -- To perform the sum we use unsigned (9 bits so Cout is not truncated)
    signal total_sum : unsigned(8 downto 0);
begin
    total_sum <= ('0' & unsigned(A)) + ('0' & unsigned(B)) + unsigned'("0" & Cin);
    Cout <= total_sum(8);
    S <= std_logic_vector(total_sum(7 downto 0));
end architecture Behavioral;

library IEEE;
use IEEE.std_logic_1164.all;

entity full_adder is
    port (
        a    : in  std_logic;
        b    : in  std_logic;
        cin  : in  std_logic;
        s    : out std_logic;
        cout : out std_logic
    );
end entity full_adder;

architecture behavioral of full_adder is
    -- p is not a port of full_adder; it is an internal wire that must be declared
    signal p : std_logic;
begin
    -- Sum
    p <= a xor b;
    s <= p xor cin;

    -- Carry (2-to-1 MUX controlled by p)
    cout <= b when p = '0' else cin;
end architecture behavioral;

architecture Structural of adder_8bit is
    -- Declaring full_adder component
    component full_adder is
        port (
            a    : in  std_logic;
            b    : in  std_logic;
            cin  : in  std_logic;
            s    : out std_logic;
            cout : out std_logic
        );
    end component full_adder;

    -- Defining internal carry lines (c(0) = Cin, c(8) = Cout)
    signal c : std_logic_vector(8 downto 0);
begin
    c(0) <= Cin;
    Cout <= c(8);

    -- Replicating 8 Full Adders in cascade
    GEN_RCA : for i in 0 to 7 generate
        FA_i : full_adder
            port map (
                a    => A(i),
                b    => B(i),
                cin  => c(i),
                s    => S(i),
                cout => c(i + 1)
            );
    end generate GEN_RCA;
end architecture Structural;
