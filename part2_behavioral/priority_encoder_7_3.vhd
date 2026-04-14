----------------------------------------------------------------------------------
-- University of Alberta - ECE 410
-- Lab 1, Part 2-1: 7:3 Priority Encoder (Behavioral)
-- Authors: Tarush Shankar, Paul Matichuk
-- Date: October 2022
--
-- Description:
--   Behavioral implementation of a 7:3 priority encoder.
--   Input:  priority_in[6:0]  (7 inputs, pin 6 = highest priority)
--   Output: priority_out[2:0] (3-bit encoded output)
--
-- Boolean expressions derived from K-map simplification:
--   Y2 = I6 + I5 + I4 + I3
--   Y1 = I6 + I5 + (NOT I6 AND NOT I5 AND NOT I4 AND NOT I3 AND (I2 + I1))
--   Y0 = I6 + (NOT I6 AND NOT I5 AND (I4 + (NOT I4 AND NOT I3 AND (I2 + (NOT I2 AND NOT I1 AND I0)))))
--
-- Priority truth table (highest active input wins):
--   I6 active -> output = 111 (7)
--   I5 active -> output = 110 (6)
--   I4 active -> output = 101 (5)
--   I3 active -> output = 100 (4)
--   I2 active -> output = 011 (3)
--   I1 active -> output = 010 (2)
--   I0 active -> output = 001 (1)
--   none      -> output = 000 (0)
----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY priority_encoder_7_3 IS
    PORT (
        priority_in  : IN  STD_LOGIC_VECTOR (6 DOWNTO 0);
        priority_out : OUT STD_LOGIC_VECTOR (2 DOWNTO 0)
    );
END priority_encoder_7_3;

ARCHITECTURE Behavioral OF priority_encoder_7_3 IS
BEGIN
    -- Y2 = I6 + I5 + I4 + I3
    priority_out(2) <= priority_in(6) OR priority_in(5) OR
                       priority_in(4) OR priority_in(3);

    -- Y1 = I6 + I5 + (/I6 /I5 /I4 /I3 (I2 + I1))
    priority_out(1) <= priority_in(6) OR priority_in(5) OR
                       (
                           (NOT priority_in(6)) AND (NOT priority_in(5)) AND
                           (NOT priority_in(4)) AND (NOT priority_in(3)) AND
                           (priority_in(2) OR priority_in(1))
                       );

    -- Y0 = I6 + /I6/I5(I5 + /I5/I4(I3 + /I3/I2/I1 I0))
    -- Simplified: I6 + /I6/I5 (I4 + /I4/I3(I2 + /I2/I1 I0))  [note: I5 typo in above corrected]
    priority_out(0) <= priority_in(6) OR
                       (
                           (NOT priority_in(6)) AND (NOT priority_in(5)) AND
                           (
                               priority_in(4) OR
                               (
                                   (NOT priority_in(4)) AND (NOT priority_in(3)) AND
                                   (
                                       priority_in(2) OR
                                       ((NOT priority_in(2)) AND (NOT priority_in(1)) AND priority_in(0))
                                   )
                               )
                           )
                       );

END Behavioral;
