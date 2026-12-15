library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seven_segment_BCD_decoder is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : in STD_LOGIC;
           D : in STD_LOGIC;
           a_out : out STD_LOGIC;
           b_out : out STD_LOGIC;
           c_out : out STD_LOGIC;
           d_out : out STD_LOGIC;
           e_out : out STD_LOGIC;
           f_out : out STD_LOGIC;
           g_out : out STD_LOGIC);
end seven_segment_BCD_decoder;

architecture Structural of seven_segment_BCD_decoder is

begin
a_out <= (C AND D) OR (B AND C) OR (NOT A AND NOT B AND NOT D)OR (NOT A AND B AND D) OR (A AND NOT B AND NOT C)
 OR (A AND NOT C AND NOT D);
b_out <= (NOT B) OR (NOT C AND NOT D) OR (A AND NOT C) OR (NOT A AND C AND D);
c_out <= (NOT C) OR (B) OR (NOT A AND D) OR (A AND NOT D);
d_out <= (NOT A AND NOT B AND NOT D) OR (NOT A AND NOT B AND C) OR (B AND C AND NOT D) 
OR (A AND NOT B AND NOT C) OR (A AND NOT C AND NOT D) OR (A AND C AND D) OR (NOT A AND B AND NOT C AND D);
e_out <= (NOT B AND NOT C AND NOT D) OR (NOT A AND C AND NOT D) OR (A AND C AND D);
f_out <= (NOT A AND NOT C AND NOT D) OR (NOT A AND B AND NOT C) OR (B AND C AND NOT D) OR (A AND NOT B AND NOT C)
 OR (A AND B AND D);
g_out <= (B AND NOT C) OR (B AND NOT D) OR (A AND NOT C) OR (A AND D) OR (NOT A AND NOT B AND C); 
end Structural;
