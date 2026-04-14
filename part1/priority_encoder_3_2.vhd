----------------------------------------------------------------------------------
-- University of Alberta - ECE 410
-- Lab 1, Part 1: 3:2 Priority Encoder (Behavioral)
-- Authors: Tarush Shankar, Paul Matichuk
-- Date: October 2022
--
-- Description:
--   Behavioral implementation of a 3:2 priority encoder.
--   Input:  priority_in[2:0]  (3 inputs, pin 2 = highest priority)
--   Output: priority_out[1:0] (2-bit encoded output)
--
-- Boolean expressions derived from K-map simplification:
--   Y1 = I2 + I3       --> priority_out(1) = priority_in(2) or priority_in(1)
--   Y0 = I3 + I3'I2'I1 --> priority_out(0) = priority_in(2) or
--                          ((not priority_in(2)) and (not priority_in(1)) and priority_in(0))
--
-- Priority truth table:
--   priority_in | priority_out
--   000         | 00
--   001         | 01
--   01x         | 10
--   1xx         | 11
----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY priority_encoder_3_2 IS
    PORT (
        priority_in  : IN  STD_LOGIC_VECTOR (2 DOWNTO 0);
        priority_out : OUT STD_LOGIC_VECTOR (1 DOWNTO 0)
    );
END priority_encoder_3_2;

ARCHITECTURE Behavioral OF priority_encoder_3_2 IS
BEGIN
    -- Y1 = I2 + I1
    priority_out(1) <= priority_in(2) OR priority_in(1);

    -- Y0 = I2 + (NOT I2 AND NOT I1 AND I0)
    priority_out(0) <= priority_in(2) OR
                       ((NOT priority_in(2)) AND (NOT priority_in(1)) AND priority_in(0));
END Behavioral;
