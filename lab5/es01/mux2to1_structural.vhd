--------------------------------------------------------------------------------
-- File    : mux2to1_structural.vhd
-- Purpose : 1-bit 2-to-1 multiplexer described in a STRUCTURAL way
--           (built from basic logic gates connected by wires).
--
-- A multiplexer (mux) forwards ONE of its data inputs to the output,
-- depending on the select signal S:
--
--         S | Y
--        ---+----
--         0 | A
--         1 | B
--
-- Boolean equation:   Y = (A AND (NOT S)) OR (B AND S)
--
-- Structural description = we draw the circuit as gates and wires. Every
-- gate is one line of code, and every wire is a SIGNAL:
--
--            +-----+
--    S ----->| NOT |----- not_S ----+
--            +-----+                |      +-----+
--                                   +----->| AND |--- A_and ---+
--    A ------------------------------------>|     |             |   +----+
--                                           +-----+             +-->| OR |-- Y
--                                           +-----+             +-->|    |
--    B ------------------------------------>| AND |--- B_and ---+   +----+
--    S ------------------------------------>|     |
--                                           +-----+
--
-- NOTE: in this version every gate is written as a concurrent assignment, so
-- the whole design fits in one file.
--
-- Entity name = mux_2to1_structural (this is the name to use in the
-- simulator and as the Quartus top-level entity).
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;   -- gives us the std_logic type

--------------------------------------------------------------------------------
-- ENTITY: the external interface (ports) of the multiplexer
--------------------------------------------------------------------------------
entity mux_2to1_structural is
    port (
        A : in  std_logic;   -- data input 0 (selected when S = '0')
        B : in  std_logic;   -- data input 1 (selected when S = '1')
        S : in  std_logic;   -- select signal
        Y : out std_logic    -- output
    );
end entity mux_2to1_structural;

--------------------------------------------------------------------------------
-- ARCHITECTURE: the internal structure
--------------------------------------------------------------------------------
architecture structural of mux_2to1_structural is

    -- Internal SIGNALS = the "wires" between the gates.
    signal not_S : std_logic;  -- output of the NOT gate:  NOT S
    signal A_and : std_logic;  -- output of the 1st AND:   A AND (NOT S)
    signal B_and : std_logic;  -- output of the 2nd AND:   B AND S

begin

    -- Each line below is ONE gate. All lines are CONCURRENT: they all work at
    -- the same time, like real hardware, and the order in which they are
    -- written does not matter.

    not_S <= not S;            -- NOT gate
    A_and <= A and not_S;      -- AND gate #1
    B_and <= B and S;          -- AND gate #2
    Y     <= A_and or B_and;   -- OR gate

end architecture structural;
