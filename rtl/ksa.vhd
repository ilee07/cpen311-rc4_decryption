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
        GENERIC (
            NUM_CORES : integer;
            CORE_ID : integer
        );
        PORT (
            clk : IN std_logic;
            reset_n : IN std_logic;
            msg_found : OUT std_logic;
            search_done : OUT std_logic;
            current_key : OUT std_logic_vector (23 downto 0)
        );
    END COMPONENT;

    -- core parameterization
    constant NUM_CORES : integer := 8; -- 1, 2, 4, 8, 16...
    type key_array_t is array (0 to NUM_CORES - 1) of std_logic_vector(23 downto 0);

    -- clock and reset signals
    signal clk, reset_n: std_logic;

    -- decryption core signals
    signal msg_found, search_done : std_logic_vector(NUM_CORES - 1 downto 0);
    signal current_key : key_array_t;

    -- display key signals
    signal display_key : std_logic_vector(23 downto 0);
    signal key_found, search_done_all : std_logic;

    -- seven segment display signals
    signal ssOut0, ssOut1, ssOut2, ssOut3, ssOut4, ssOut5 : std_logic_vector(6 downto 0);
    signal nIn0, nIn1, nIn2, nIn3, nIn4, nIn5 : std_logic_vector(3 downto 0);

begin

    clk <= CLOCK_50;
    reset_n <= KEY(3);

    HEX0 <= ssOut0;
    HEX1 <= ssOut1;
    HEX2 <= ssOut2;
    HEX3 <= ssOut3;
    HEX4 <= ssOut4;
    HEX5 <= ssOut5;

    nIn0 <= display_key(3 downto 0);
    nIn1 <= display_key(7 downto 4);
    nIn2 <= display_key(11 downto 8);
    nIn3 <= display_key(15 downto 12);
    nIn4 <= display_key(19 downto 16);
    nIn5 <= display_key(23 downto 20);

    LEDR(0) <= key_found;
    LEDR(1) <= search_done_all;

    gen_cores : for i in 0 to NUM_CORES - 1 generate
        u_decryption : Decryption_Core
            generic map (
                NUM_CORES => NUM_CORES,
                CORE_ID => i
            )
            port map (
                clk => clk,
                reset_n => reset_n,
                msg_found => msg_found(i),
                search_done => search_done(i),
                current_key => current_key(i)
            );
    end generate gen_cores;

    process(clk, reset_n) 
        variable all_done : std_logic := '1'; 
    begin
        if reset_n = '0' then
            display_key <= (others => '0');
            key_found <= '0';
            search_done_all <= '0';
        elsif rising_edge(clk) then
            if search_done_all = '0' and key_found = '0' then
                display_key <= current_key(0);
                
                for i in 0 to NUM_CORES - 1 loop
                    if search_done(i) = '0' then
                        all_done := '0';
                    end if;

                    search_done_all <= all_done;

                    if msg_found(i) = '1' then 
                        display_key <= current_key(i);
                        key_found <= '1';
                    end if;
                end loop;
            end if;
        end if;
    end process;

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
