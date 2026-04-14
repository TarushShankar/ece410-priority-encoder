----------------------------------------------------------------------------------
-- University of Alberta - ECE 410
-- Lab 1, Part 2-2: 7:3 Priority Encoder (Structural)
-- Authors: Tarush Shankar, Paul Matichuk
-- Date: October 2022
--
-- Description:
--   Structural implementation of a 7:3 priority encoder built from
--   two instantiated 3:2 priority encoders with glue logic.
--
--   Architecture:
--     - encL (lower encoder): handles input bits 2 downto 0 (I0, I1, I2)
--     - encH (upper encoder): handles input bits 6 downto 4 (I4, I5, I6)
--     - upper_enable: OR of priority_in(6 downto 3) — selects upper encoder
--     - Y2 is driven directly by upper_enable
--     - Y1, Y0 are muxed between upper and lower encoder outputs
--       based on upper_enable
--
--   Glue logic:
--     upper_enable = I6 OR I5 OR I4 OR I3
--     Y2           = upper_enable
--     Y1           = (NOT upper_enable AND priority_outL(1)) OR
--                    (upper_enable AND priority_outU(1))
--     Y0           = (NOT upper_enable AND priority_outL(0)) OR
--                    (upper_enable AND priority_outU(0))
----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- Re-declare the 3:2 encoder entity for use as a component within this file
ENTITY priority_encoder_3_2 IS
    PORT (
        priority_in  : IN  STD_LOGIC_VECTOR (2 DOWNTO 0);
        priority_out : OUT STD_LOGIC_VECTOR (1 DOWNTO 0)
    );
END priority_encoder_3_2;

ARCHITECTURE Behavioral OF priority_encoder_3_2 IS
BEGIN
    priority_out(1) <= priority_in(2) OR priority_in(1);
    priority_out(0) <= priority_in(2) OR
                       ((NOT priority_in(2)) AND (NOT priority_in(1)) AND priority_in(0));
END Behavioral;

----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY priority_encoder_7_3_simple IS
    PORT (
        priority_in  : IN  STD_LOGIC_VECTOR (6 DOWNTO 0);
        priority_out : OUT STD_LOGIC_VECTOR (2 DOWNTO 0)
    );
END priority_encoder_7_3_simple;

ARCHITECTURE Structural OF priority_encoder_7_3_simple IS

    -- Declare 3:2 encoder as a component
    COMPONENT priority_encoder_3_2
        PORT (
            priority_in  : IN  STD_LOGIC_VECTOR (2 DOWNTO 0);
            priority_out : OUT STD_LOGIC_VECTOR (1 DOWNTO 0)
        );
    END COMPONENT;

    -- Intermediate signals
    SIGNAL priority_outL : STD_LOGIC_VECTOR (1 DOWNTO 0); -- output of lower 3:2 encoder
    SIGNAL priority_outU : STD_LOGIC_VECTOR (1 DOWNTO 0); -- output of upper 3:2 encoder
    SIGNAL upper_enable  : STD_LOGIC;                      -- selector: high when any of I3-I6 active

BEGIN

    -- Lower encoder: handles priority_in(2 downto 0) -> I0, I1, I2
    encL : priority_encoder_3_2
        PORT MAP (
            priority_in(2 DOWNTO 0) => priority_in(2 DOWNTO 0),
            priority_out             => priority_outL
        );

    -- Upper encoder: handles priority_in(6 downto 4) -> I4, I5, I6
    encH : priority_encoder_3_2
        PORT MAP (
            priority_in(2 DOWNTO 0) => priority_in(6 DOWNTO 4),
            priority_out             => priority_outU
        );

    -- Glue logic process
    PROCESS(priority_in, priority_outL, priority_outU, upper_enable)
    BEGIN
        -- Selector: asserted when any input I3 through I6 is active
        upper_enable <= priority_in(6) OR priority_in(5) OR
                        priority_in(4) OR priority_in(3);

        -- Y2 is purely driven by upper_enable
        priority_out(2) <= upper_enable;

        -- Y1 and Y0 muxed between upper and lower encoder outputs
        priority_out(1) <= ((NOT upper_enable) AND priority_outL(1)) OR
                           (upper_enable AND priority_outU(1));

        priority_out(0) <= ((NOT upper_enable) AND priority_outL(0)) OR
                           (upper_enable AND priority_outU(0));
    END PROCESS;

END Structural;
