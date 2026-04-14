----------------------------------------------------------------------------------
-- University of Alberta - ECE 410
-- Lab 1, Part 1: 3:2 Priority Encoder Testbench
-- Authors: Tarush Shankar, Paul Matichuk
-- Date: October 2022
--
-- Description:
--   Testbench for the 3:2 priority encoder.
--   Exhaustively tests all 8 input combinations (2^3).
--   Each input is applied for 10ns.
----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY priority_encoder_3_2_tb IS
END priority_encoder_3_2_tb;

ARCHITECTURE Behavioral OF priority_encoder_3_2_tb IS

    -- Component declaration
    COMPONENT priority_encoder_3_2
        PORT (
            priority_in  : IN  STD_LOGIC_VECTOR (2 DOWNTO 0);
            priority_out : OUT STD_LOGIC_VECTOR (1 DOWNTO 0)
        );
    END COMPONENT;

    -- Testbench signals
    SIGNAL priority_in_tb  : STD_LOGIC_VECTOR (2 DOWNTO 0) := "000";
    SIGNAL priority_out_tb : STD_LOGIC_VECTOR (1 DOWNTO 0);

BEGIN

    -- Instantiate the unit under test
    UUT: priority_encoder_3_2
        PORT MAP (
            priority_in  => priority_in_tb,
            priority_out => priority_out_tb
        );

    -- Stimulus: cycle through all 8 input combinations
    STIM_PROC: PROCESS
    BEGIN
        FOR i IN 0 TO 7 LOOP
            priority_in_tb <= STD_LOGIC_VECTOR(TO_UNSIGNED(i, 3));
            WAIT FOR 10 ns;
        END LOOP;
        WAIT;
    END PROCESS;

END Behavioral;
