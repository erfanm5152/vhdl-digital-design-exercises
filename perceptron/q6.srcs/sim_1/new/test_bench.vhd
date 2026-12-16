entity test_bench is
end test_bench;


architecture tb of test_bench is 
    component perceptron 
--        Port (x1,x2,x3: in integer;
--          o: out integer);
        Port (x1,x2,x3,x4,x5,x6,x7,x8,x9,x10,x11,x12,x13,x14,x15,x16: in integer;
          o: out integer);
    end component;
    
    signal x1,x2,x3,x4,x5,x6,x7,x8,x9,x10,x11,x12,x13,x14,x15,x16,o: integer := 0;
begin
    x1 <= 2;
    x2 <= 6;
    x3 <= -2;
    x4 <= 2;
    x5 <= 6;
    x6 <= -2;
    x7 <= 2;
    x8 <= 6;
    x9 <= -2;
    x10 <= 2;
    x11 <= 6;
    x12 <= -2;
    x13 <= 2;
    x14 <= 6;
    x15 <= -2;
    x16 <= 2;
    p1:perceptron port map(x1=>x1,x2=>x2,x3=>x3,x4=>x4,x5=>x5,x6=>x6,x7=>x7,x8=>x8,x9=>x9,
    x10=>x10,x11=>x11,x12=>x12,x13=>x13,x14=>x14,x15=>x15,x16=>x16,o=>o);
    
end tb;