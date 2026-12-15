library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
entity LFSR is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           lfsr_out : out STD_LOGIC_VECTOR (63 downto 0));
end LFSR;

architecture Behavioral_concat of LFSR is
    signal lfsr_reg: std_logic_vector(63 downto 0):= (others => '0');
begin

    process(clk)
        variable xor_result: std_logic;
    begin
        if rst='1' then
            lfsr_reg <= (22=>'1',60=>'1',0=>'1',others=>'0');
        elsif rising_edge(clk) then
            xor_result := lfsr_reg(22) xor lfsr_reg(6) xor lfsr_reg(0) xor lfsr_reg(58);
            lfsr_reg <= xor_result & lfsr_reg(63 downto 1);
        end if;
    end process;
    
    lfsr_out <= lfsr_reg;
end Behavioral_concat;

architecture Behavioral_shift of LFSR is
    signal lfsr_reg: std_logic_vector(63 downto 0):= (others => '0');
begin

    process(clk)
        variable xor_result: std_logic;
        variable shifted: std_logic_vector(63 downto 0);
    begin
        if rst='1' then
            lfsr_reg <= (22=>'1',60=>'1',0=>'1',others=>'0');
        elsif rising_edge(clk) then
            xor_result := lfsr_reg(22) xor lfsr_reg(6) xor lfsr_reg(0) xor lfsr_reg(58);
--            shifted := std_logic_vector(shift_right(unsigned(lfsr_reg),1));
            shifted := to_stdlogicvector(to_bitvector(lfsr_reg) srl 1);
            lfsr_reg(63) <= xor_result;
            lfsr_reg(62 downto 0) <= shifted(62 downto 0);
        end if;
    end process;   
    lfsr_out <= lfsr_reg;
end Behavioral_shift;
