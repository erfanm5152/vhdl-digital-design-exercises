library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parallel_to_serial is
    Port ( Ref_CLK : in STD_LOGIC;
           Load : in STD_LOGIC;
           input : in STD_LOGIC_VECTOR (31 downto 0);
           Reset : in STD_LOGIC;
           CLK : out STD_LOGIC;
           DATA : out STD_LOGIC);
end parallel_to_serial;

architecture Behavioral of parallel_to_serial is
    signal data_reg     : std_logic_vector(31 downto 0);
    signal shift_reg    : std_logic_vector(31 downto 0);
    signal bit_counter  : integer range -1 to 31;
    signal baud_counter : integer range 0 to 216; -- for 115200 baud rate
    signal mid_clk : std_logic:='0';
    
begin
    baud_rate_gen : process(ref_clk, Reset)
    begin
        if Reset = '1' then
            baud_counter <= 0;
            mid_clk <= mid_clk and '0';
        elsif rising_edge(ref_clk) then
            if baud_counter = 108 or load = '1' then -- 25MHz / 115200 = 216 ==> 216 / 2 = 108 
                baud_counter <= 1;
                mid_clk <= not mid_clk;
            else
                baud_counter <= baud_counter + 1;
            end if;
        end if;
    end process;
    
    shift_reg_proc : process(mid_clk, load ,Reset)
    begin
        if Reset = '1' then
            shift_reg <= (others => '0');
            bit_counter <= 0;
        elsif rising_edge(mid_clk) then
            if load = '1' then
                shift_reg <= input;
                bit_counter <= 31;
            elsif bit_counter /= -1 then
                shift_reg <= '0' & shift_reg(31 downto 1);
                bit_counter <= bit_counter - 1;
            end if;
        end if;
    end process;
    clk <= mid_clk;
    DATA <= shift_reg(0) when load = '0' and bit_counter /= -1  else 'U';

end Behavioral;
