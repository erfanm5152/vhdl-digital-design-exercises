library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.NUMERIC_STD.all;

entity Traffic_Light_Controller is
    Port ( clk : in STD_LOGIC;
           sensor_N : in STD_LOGIC;
           sensor_S : in STD_LOGIC;
           sensor_W : in STD_LOGIC;
           sensor_E : in STD_LOGIC;
           request_N1 : in STD_LOGIC;
           request_N2 : in STD_LOGIC;
           request_S1 : in STD_LOGIC;
           request_S2 : in STD_LOGIC;
           request_W1 : in STD_LOGIC;
           request_W2 : in STD_LOGIC;
           request_E1 : in STD_LOGIC;
           request_E2 : in STD_LOGIC;
           emergency_NS : in STD_LOGIC;
           emergency_EW : in STD_LOGIC;
           lights_N : out STD_LOGIC_VECTOR (2 downto 0);
           lights_S : out STD_LOGIC_VECTOR (2 downto 0);
           lights_E : out STD_LOGIC_VECTOR (2 downto 0);
           lights_W : out STD_LOGIC_VECTOR (2 downto 0);
           seven_segments_N_0: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_N_1: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_S_0: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_S_1: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_E_0: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_E_1: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_W_0: out STD_LOGIC_VECTOR(6 downto 0);
           seven_segments_W_1: out STD_LOGIC_VECTOR(6 downto 0);
           pedestrian_light_N : out STD_LOGIC_VECTOR (1 downto 0);
           pedestrian_light_S : out STD_LOGIC_VECTOR (1 downto 0);
           pedestrian_light_E : out STD_LOGIC_VECTOR (1 downto 0);
           pedestrian_light_W : out STD_LOGIC_VECTOR (1 downto 0));
end Traffic_Light_Controller;

architecture RTL of Traffic_Light_Controller is

    COMPONENT seven_segment_BCD_decoder 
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
    END component;
    
    type state_type is (START,green_EW,yellow_EW,green_NS,yellow_NS);
    subtype timer_type is integer range 0 to 99;
    signal CUR: state_type := START;
    signal NXT: state_type := green_EW;
    signal timer: timer_type := 80;
    signal seven_segment_0 : STD_LOGIC_VECTOR(6 downto 0);
    signal seven_segment_1 : STD_LOGIC_VECTOR(6 downto 0);
    signal digit0_dec: STD_LOGIC_VECTOR(3 downto 0);
    signal digit1_dec: STD_LOGIC_VECTOR(3 downto 0);
    
    signal timer_change : timer_type := 0;
begin

    seven_segments_N_0 <= seven_segment_0;
    seven_segments_S_0 <= seven_segment_0;
    seven_segments_E_0 <= seven_segment_0;
    seven_segments_W_0 <= seven_segment_0;
    seven_segments_N_1 <= seven_segment_1;
    seven_segments_S_1 <= seven_segment_1;
    seven_segments_E_1 <= seven_segment_1;
    seven_segments_W_1 <= seven_segment_1;
    
    decoder0: seven_segment_BCD_decoder PORT MAP(
        A=> digit0_dec(3),
        B=> digit0_dec(2),
        C=> digit0_dec(1),
        D=> digit0_dec(0),
        a_out => seven_segment_0(6),
        b_out => seven_segment_0(5),
        c_out => seven_segment_0(4),
        d_out => seven_segment_0(3),
        e_out => seven_segment_0(2),
        f_out => seven_segment_0(1),
        g_out => seven_segment_0(0)
    );
    decoder1: seven_segment_BCD_decoder PORT MAP(
        A=> digit1_dec(3),
        B=> digit1_dec(2),
        C=> digit1_dec(1),
        D=> digit1_dec(0),
        a_out => seven_segment_1(6),
        b_out => seven_segment_1(5),
        c_out => seven_segment_1(4),
        d_out => seven_segment_1(3),
        e_out => seven_segment_1(2),
        f_out => seven_segment_1(1),
        g_out => seven_segment_1(0)
    );
    
    digits: process (timer) 
        variable timer_var: timer_type;
        variable digit0: integer range 0 to 9;
        variable digit1: integer range 0 to 9;
    begin
        timer_var := timer;
        digit0 := timer_var mod 10;
        digit1 := (timer_var / 10) mod 10 ;
        digit0_dec <= std_logic_vector(to_unsigned(digit0, 4));
        digit1_dec <= std_logic_vector(to_unsigned(digit1, 4));
        
    end process digits;
    
    clock:process(clk)
    begin
        if rising_edge(clk) and timer_change = 0 then
            CUR <= NXT;
        end if;
       
    end process clock;
    
    
    lights: process(CUR)
    begin
        case CUR is
        when green_NS =>
                lights_N <= "100";
                lights_S <= "100";
                lights_E <= "001";
                lights_W <= "001";
                pedestrian_light_N <= "10";
                pedestrian_light_S <= "10";
                pedestrian_light_E <= "01";
                pedestrian_light_W <= "01";
        when yellow_NS =>
                lights_N <= "010";
                lights_S <= "010";
                lights_E <= "001";
                lights_W <= "001";
                pedestrian_light_N <= "01";
                pedestrian_light_S <= "01";
                pedestrian_light_E <= "01";
                pedestrian_light_W <= "01";
        when green_EW =>
                lights_N <= "001";
                lights_S <= "001";
                lights_E <= "100";
                lights_W <= "100";
                pedestrian_light_N <= "01";
                pedestrian_light_S <= "01";
                pedestrian_light_E <= "10";
                pedestrian_light_W <= "10";
        when yellow_EW =>
                lights_N <= "001";
                lights_S <= "001";
                lights_E <= "010";
                lights_W <= "010";
                pedestrian_light_N <= "01";
                pedestrian_light_S <= "01";
                pedestrian_light_E <= "01";
                pedestrian_light_W <= "01";
        when others =>
                lights_N <= "000";
                lights_S <= "000";
                lights_E <= "000";
                lights_W <= "000";
                pedestrian_light_N <= "00";
                pedestrian_light_S <= "00";
                pedestrian_light_E <= "00";
                pedestrian_light_W <= "00";
        end case;
    end process;
    
    
    process_change_state: process
        variable timer_var : timer_type;
    begin
        wait on CUR,timer,sensor_N,sensor_S,sensor_E,sensor_W,emergency_NS ,emergency_EW, request_N1,request_N2,request_S1,request_S2,request_E1,request_E2,request_W1,request_W2;
        timer_var := timer;
        case CUR is 
            when START =>
                timer_change <= 80;
                NXT <= green_EW;
                wait until timer = timer_change - 1;
                timer_change <= 0;
                
            when green_EW =>
                if (emergency_EW = '1') or ((sensor_N = '1' or sensor_S='1' or (request_E1 = '1' or request_E2 = '1' or request_W1 = '1' or request_W2= '1')) and timer_var=0 and emergency_NS = '0') then
                    timer_change <= 5;
                    NXT <= yellow_EW;
                    wait until timer = timer_change - 1;
                    timer_change <= 0;
                    
                else
                    NXT <= green_EW;
                end if;
                if (timer_var > 15) and (request_E1 = '1' or request_E2 = '1' or request_W1 = '1' or request_W2= '1') then
                    timer_change <= 15;
                    NXT <= green_EW;
                    wait until timer = timer_change - 1;
                    timer_change <= 0;
                    
                end if;
            when yellow_EW =>
                if timer_var = 0 then
                    timer_change <= 60;
                    NXT <= green_NS;
                    wait until timer = timer_change - 1;
                    timer_change <= 0;
                    
                else
                    NXT <= yellow_EW;
                end if;
            when green_NS =>
                if (emergency_NS = '1') or ((sensor_E = '1' or sensor_W='1' or (request_N1 = '1' or request_N2 = '1' or request_S1 = '1' or request_S2= '1')) and timer_var=0 and emergency_EW = '0') then
                    timer_change <= 5;
                    NXT <= yellow_NS;
                    wait until timer = timer_change - 1;
                    timer_change <= 0;
                    
                else
                    NXT <= green_NS;
                end if;
                if (timer_var > 15) and (request_N1 = '1' or request_N2 = '1' or request_S1 = '1' or request_S2= '1') then
                    timer_change <= 15;
                    NXT <= green_NS;
                    wait until timer = timer_change - 1;
                    timer_change <= 0;
                    
                end if;
            when yellow_NS =>
                if timer_var = 0 then
                    timer_change <= 80;
                    NXT <= green_EW;
                    wait until timer = timer_change - 1;
                    timer_change <= 0;
                    
                else
                    NXT <= yellow_NS;
                end if;
         end case;
    end process ;
    
    process_timer: process
        variable timer_var :timer_type;
    begin
       timer_var := timer;
       if (timer_change /= 0) then
           timer_var := timer_change;
       end if;
       if (timer_var > 0) then
           timer_var := timer_var - 1;
       end if;
       timer <= timer_var;
       wait for 1 sec;
    end process process_timer;
    
end RTL;
