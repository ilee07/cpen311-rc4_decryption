library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ksa is
    port(
        CLOCK_50            : in  std_logic;  -- Clock pin
        KEY                 : in  std_logic_vector(3 downto 0);  -- push button switches
        SW                 : in  std_logic_vector(9 downto 0);  -- slider switches
        LEDR : out std_logic_vector(9 downto 0);  -- red lights
        HEX0 : out std_logic_vector(6 downto 0);
        HEX1 : out std_logic_vector(6 downto 0);
        HEX2 : out std_logic_vector(6 downto 0);
        HEX3 : out std_logic_vector(6 downto 0);
        HEX4 : out std_logic_vector(6 downto 0);
        HEX5 : out std_logic_vector(6 downto 0));
end ksa;

architecture rtl of ksa is
    COMPONENT SevenSegmentDisplayDecoder IS
        PORT (
            ssOut : OUT STD_LOGIC_VECTOR (6 DOWNTO 0);
            nIn : IN STD_LOGIC_VECTOR (3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT Decryption_Core IS
        PORT (
            clk : IN std_logic;
            reset_n : IN std_logic;
            secret_key_input : IN std_logic_vector(9 downto 0)
        );
    END COMPONENT;

    -- clock and reset signals  
	signal clk, reset_n : std_logic;
    signal secret_key_input : std_logic_vector(9 downto 0);
    signal ssOut0, ssOut1, ssOut2, ssOut3, ssOut4, ssOut5 : std_logic_vector(6 downto 0);
    signal nIn0, nIn1, nIn2, nIn3, nIn4, nIn5 : std_logic_vector(3 downto 0);

begin

    clk <= CLOCK_50;
    reset_n <= KEY(3);
    secret_key_input <= SW;
    HEX0 <= ssOut0;
    HEX1 <= ssOut1;
    HEX2 <= ssOut2;
    HEX3 <= ssOut3;
    HEX4 <= ssOut4;
    HEX5 <= ssOut5;
    nIn0 <= SW(3 downto 0);
    nIn1 <= SW(7 downto 4);
    nIn2 <= "00" & SW(9 downto 8);
    nIn3 <= "0000";
    nIn4 <= "0000";
    nIn5 <= "0000";

    u_decryption : Decryption_Core
        port map (
            clk => clk,
            reset_n => reset_n,
            secret_key_input => secret_key_input
        );

    u_seven_0 : SevenSegmentDisplayDecoder
        port map (
            ssOut => ssOut0,
            nIn => nIn0
        );

    u_seven_1 : SevenSegmentDisplayDecoder
        port map (
            ssOut => ssOut1,
            nIn => nIn1
        );

    u_seven_2 : SevenSegmentDisplayDecoder
        port map (
            ssOut => ssOut2,
            nIn => nIn2
        );

    u_seven_3 : SevenSegmentDisplayDecoder
        port map (
            ssOut => ssOut3,
            nIn => nIn3
        );

    u_seven_4 : SevenSegmentDisplayDecoder
        port map (
            ssOut => ssOut4,
            nIn => nIn4
        );

    u_seven_5 : SevenSegmentDisplayDecoder
        port map (
            ssOut => ssOut5,
            nIn => nIn5
        );

end rtl;