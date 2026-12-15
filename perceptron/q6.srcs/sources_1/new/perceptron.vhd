library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity perceptron is
    Port (x1,x2,x3,x4,x5,x6,x7,x8,x9,x10,x11,x12,x13,x14,x15,x16: in integer;
          o: out integer);
end perceptron;

architecture Behavioral of perceptron is
    constant w1 : integer := 5;
    constant w2 : integer := 1;
    constant w3 : integer := -2;
    constant w4 : integer := 5;
    constant w5 : integer := 1;
    constant w6 : integer := -2;
    constant w7 : integer := 5;
    constant w8 : integer := 1;
    constant w9 : integer := -2;
    constant w10 : integer := 5;
    constant w11 : integer := 1;
    constant w12 : integer := -2;
    constant w13 : integer := 5;
    constant w14 : integer := 1;
    constant w15 : integer := -2;
    constant w16 : integer := -2;
    constant b : integer := 3;
    function ReLU(input : integer) return integer is
    begin
        if input > 0 then
            return input;
        else
            return 0;
        end if;
    end ReLU;
begin
    
    o <= ReLU(b+x1*w1+x2*w2+x3*w3+x4*w4+x5*w5+x6*w6+x7*w7+x8*w8+x9*w9+x10*w10+x11*w11+x12*w12+x13*w13+x14*w14+x15*w15+x16*w16);

end Behavioral;
