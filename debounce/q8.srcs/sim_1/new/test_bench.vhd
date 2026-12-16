library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity test_bench is
end test_bench;


architecture tb of test_bench is
    component debounce 
    Port ( clk : in STD_LOGIC;
           button : in STD_LOGIC;
           debounced_button : out STD_LOGIC);
    end component;
    
    signal clk : std_logic :='0';
    signal button : std_logic :='1';
    signal debounced_button1,debounced_button2 : std_logic;
    for debouncer1:debounce use entity work.debounce(Behavioral1);
    for debouncer2:debounce use entity work.debounce(Behavioral2);
begin
    process begin
       wait for 10 ns;
       clk <= not clk;
    end process;
    button <= '1','0' after 260 ns,'1' after 261 ns,'0'after 263 ns, '1' after 265 ns,'0'after 268 ns;
    debouncer1: debounce port map (clk => clk , button => button , debounced_button => debounced_button1);
    debouncer2: debounce port map (clk => clk , button => button , debounced_button => debounced_button2);
    
end tb;