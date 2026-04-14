----------------------------------------------------------------------------------
-- University of Alberta - ECE 410
-- Lab 1, Part 2-2: 7:3 Priority Encoder Testbench (Structural)
-- Authors: Tarush Shankar, Paul Matichuk
-- Date: October 2022
--
-- Description:
--   Testbench for the structural 7:3 priority encoder.
--   Exhaustively tests all 128 input combinations (2^7).
--   Each input is applied for 10ns.
----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY priority_encoder_7_3_simple_tb IS
END priority_encoder_7_3_simple_tb;

ARCHITECTURE Behavioral OF priority_encoder_7_3_simple_tb IS

    COMPONENT priority_encoder_7_3_simple
        PORT (
            priority_in  : IN  STD_LOGIC_VECTOR (6 DOWNTO 0);
            priority_out : OUT STD_LOGIC_VECTOR (2 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL priority_in_tb  : STD_LOGIC_VECTOR (6 DOWNTO 0) := "0000000";
    SIGNAL priority_out_tb : STD_LOGIC_VECTOR (2 DOWNTO 0);

BEGIN

    UUT: priority_encoder_7_3_simple
        PORT MAP (
            priority_in  => priority_in_tb,
            priority_out => priority_out_tb
        );

    STIM_PROC: PROCESS
    BEGIN
        FOR i IN 0 TO 127 LOOP
            priority_in_tb <= STD_LOGIC_VECTOR(TO_UNSIGNED(i, 7));
            WAIT FOR 10 ns;
        END LOOP;
        WAIT;
    END PROCESS;

END Behavioral;
