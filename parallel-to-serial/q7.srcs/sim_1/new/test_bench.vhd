library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity test_bench is
end test_bench;
architecture tb of test_bench is
    
    component parallel_to_serial 
        Port ( Ref_CLK : in STD_LOGIC;
           Load : in STD_LOGIC;
           input : in STD_LOGIC_VECTOR (31 downto 0);
           Reset : in STD_LOGIC;
           CLK : out STD_LOGIC;
           DATA : out STD_LOGIC);
    end component;
    
    signal Ref_CLK,Reset: std_logic:='0';
    signal Load: std_logic := '1';
    signal CLk,DATA: std_logic;
    signal input: std_logic_vector(31 downto 0);
    
begin
    clk_process: process 
    begin
        Ref_CLK <= not Ref_CLK;
        wait for 20 ns; -- 25 MHz = T
    end process; 
    input <= (15=>'1',16 to 20 => '1', 5=>'1', 8=>'1' , 12 => '1', 31=>'1' ,others => '0');
    Load <= '1','0' after 80 ns;
    p_TO_s: parallel_to_serial port map (Ref_CLK=>Ref_CLK,Load=>Load,input=>input,Reset=>Reset,CLK=>CLK,DATA=>DATA);
end tb;