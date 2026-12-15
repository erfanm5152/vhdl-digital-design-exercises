library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity test_bench is 
end test_bench;


architecture tb of test_bench is
    
    component LFSR Port ( 
           clk : in std_logic;
           rst : in std_logic;
           lfsr_out : out std_logic_vector (63 downto 0));
    end component;
    signal lfsr_out_concat,lfsr_out_shift : std_logic_vector(63 downto 0);
    signal clk,rst: std_logic := '0';
    
    for lfsr_concat:LFSR use entity work.LFSR(Behavioral_concat);
    for lfsr_shift:LFSR use entity work.LFSR(Behavioral_shift);
begin
    clk_process: process
    begin
        wait for 25 ns;
        clk <= not clk;
    end process;
    rst <= '1' after 20 ns, '0' after 35 ns;
    lfsr_concat: LFSR port map(clk=>clk,rst=> rst , lfsr_out=>lfsr_out_concat);
    lfsr_shift: LFSR port map(clk=>clk,rst=> rst , lfsr_out=>lfsr_out_shift);
    
end tb;