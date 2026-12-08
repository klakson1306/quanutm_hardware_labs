library IEEE;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity adder_cb is
port (a,b: in std_logic_vector(7 downto 0);
		c_in: in std_logic;
		t: out std_logic_vector(7 downto 0);
		c_out: out std_logic
		);
end adder_cb;

architecture str of adder_cb is

	component mux 
	port(a,b,sel: in std_logic;
			c: out std_logic);
	end component;

	component FA_4bit 
	port(a,b: in std_logic_vector(3 downto 0);
		c_in: in std_logic;
		c_out: out std_logic;
		s: out std_logic_vector(3 downto 0));
	end component;

	signal c, sel, c_mux: std_logic_vector(1 downto 0);

begin

	-- Two 4-bits Full Adder (formed by 4 Adders each) to compute the sum of first and second block
	Block_0: FA_4Bit port map(a => a(3 downto 0), b => b(3 downto 0), c_in => c_in, c_out => c(0), s => t(3 downto 0));
	Block_1: FA_4Bit port map(a => a(7 downto 4), b => b(7 downto 4), c_in => c_mux(0), c_out => c(1), s => t(7 downto 4));

	-- Bypass Multiplexers ('a' if sel='0' or 'b' if sel='1')
	mux_0: mux port map(a => c(0), b => c_in, sel => sel(0), c => c_mux(0));
	mux_1: mux port map(a => c(1), b => c_mux(0), sel => sel(1), c => c_mux(1));

	-- Bypass Signals BP (P0*P1*P2*P3 and P4*P5*P6*P7)
	sel(0) <= (a(0) xor b(0)) and (a(1) xor b(1)) and (a(2) xor b(2)) and (a(3) xor b(3));
	sel(1) <= (a(4) xor b(4)) and (a(5) xor b(5)) and (a(6) xor b(6)) and (a(7) xor b(7));

	-- Final rest of the operation exiting from the second MUX 
	c_out <= c_mux(1);

end str;
