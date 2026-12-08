--------------------------------------------------------------------------------
-- File    : mux2to1_behavioural.vhd
-- Purpose : 1-bit 2-to-1 multiplexer described in a BEHAVIOURAL way.
--
-- Behavioural description = we describe WHAT the circuit does, not HOW it is
-- built from gates. The synthesis tool decides which gates to use.
--
--         S | Y
--        ---+----
--         0 | A
--         1 | B
--
-- This file shows two equivalent ways to write the same behaviour:
--   (A) a PROCESS with an if/else      -> active
--   (B) a concurrent "when ... else"   -> commented out (use ONE at a time)
--
-- The ports are identical to mux2to1_structural.vhd, so the two are
-- interchangeable and can be compared in the same testbench.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity mux_2to1_behavioural is
    port (
        A : in  std_logic;   -- data input 0 (selected when S = '0')
        B : in  std_logic;   -- data input 1 (selected when S = '1')
        S : in  std_logic;   -- select signal
        Y : out std_logic    -- output
    );
end entity mux_2to1_behavioural;

architecture behavioural of mux_2to1_behavioural is
begin

    ----------------------------------------------------------------------------
    -- (A) PROCESS version
    --
    -- A process is a block of SEQUENTIAL statements (executed top to bottom,
    -- like in a software language). It is "woken up" whenever a signal in its
    -- SENSITIVITY LIST (the parentheses after the word "process") changes.
    --
    -- IMPORTANT: for combinational logic, the sensitivity list must contain
    -- ALL the signals that are read inside the process (A, B, S).
    -- Forgetting one is a classic beginner mistake: the simulation would not
    -- update when that signal changes!
    ----------------------------------------------------------------------------
    mux_proc : process (A, B, S)
    begin
        if S = '0' then
            Y <= A;
        else
            Y <= B;
        end if;
    end process mux_proc;

    ----------------------------------------------------------------------------
    -- (B) Concurrent conditional assignment (equivalent to (A)).
    --     To try it: comment out the process above and uncomment this line.
    --     Do NOT keep both active: two drivers on the same output Y would be
    --     a conflict.
    ----------------------------------------------------------------------------
    -- Y <= A when S = '0' else B;

end architecture behavioural;
