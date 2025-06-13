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

begin

    clk <= CLOCK_50;
    reset_n <= KEY(3);
    secret_key_input <= SW;

    u_decryption : Decryption_Core
        port map (
            clk => clk,
            reset_n => reset_n,
            secret_key_input => secret_key_input
        );

end rtl;