LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY test_bench IS
END test_bench;

ARCHITECTURE test OF test_bench IS
COMPONENT Traffic_Light_Controller
    PORT(
         clk : IN  std_logic;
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
         pedestrian_light_W : out STD_LOGIC_VECTOR (1 downto 0)
        );
    END COMPONENT;
 
   signal clk : std_logic := '0';
   constant clk_period : time := 50 ms;
   signal sensor_N,sensor_S,sensor_W,sensor_E: STD_LOGIC;
   signal request_N1,request_N2,request_S1,request_S2,request_E1,request_E2,request_W1,request_W2: STD_LOGIC;
   signal emergency_NS,emergency_EW: STD_LOGIC;
   signal lights_N,lights_S,lights_E,lights_W: STD_LOGIC_VECTOR (2 downto 0);
   signal pedestrian_light_N,pedestrian_light_S,pedestrian_light_E,pedestrian_light_W: STD_LOGIC_VECTOR (1 downto 0);
   signal seven_segments_N_0,seven_segments_N_1,seven_segments_S_0,seven_segments_S_1,seven_segments_E_0,seven_segments_E_1,seven_segments_W_0,seven_segments_W_1:STD_LOGIC_VECTOR(6 downto 0); 
   
BEGIN
    
   uut: Traffic_Light_Controller PORT MAP (
         clk => clk,
         sensor_N => sensor_N ,
         sensor_S => sensor_S ,
         sensor_W => sensor_W ,
         sensor_E => sensor_E ,
         request_N1 => request_N1,
         request_N2 => request_N2,
         request_S1 => request_S1,
         request_S2 => request_S2,
         request_W1 => request_W1,
         request_W2 => request_W2,
         request_E1 => request_E1,
         request_E2 => request_E2,
         emergency_NS => emergency_NS,
         emergency_EW => emergency_EW,
         lights_N => lights_N,
         lights_S => lights_S,
         lights_E => lights_E,
         lights_W => lights_W,
         seven_segments_N_0 => seven_segments_N_0,
         seven_segments_N_1 => seven_segments_N_1,
         seven_segments_S_0 => seven_segments_S_0,
         seven_segments_S_1 => seven_segments_S_1,
         seven_segments_E_0 => seven_segments_E_0,
         seven_segments_E_1 => seven_segments_E_1,
         seven_segments_W_0 => seven_segments_W_0,
         seven_segments_W_1 => seven_segments_W_1,
         pedestrian_light_N => pedestrian_light_N,
         pedestrian_light_S => pedestrian_light_S,
         pedestrian_light_E => pedestrian_light_E,
         pedestrian_light_W => pedestrian_light_W
        );
        
        sensor_N <= '1';
        sensor_S <= '1';
        sensor_E <= '1', '0' after 60 sec;
        sensor_W <= '1', '0' after 60 sec;
        
        emergency_NS <= '0','1' after 18 sec, '0' after 20 sec;
        emergency_EW <= '0' ,'1' after 5 sec ,'0' after 10 sec;
        
        request_N1 <= '0';
        request_N2 <= '0';
        request_S1 <= '0';
        request_S2 <= '0';
        request_W1 <= '0','1' after 30 sec , '0' after 40 sec;
        request_W2 <= '0';
        request_E1 <= '0';
        request_E2 <= '0';
        

   clk_process :process
   begin
        clk <= not clk;
        wait for clk_period/2;
   end process;
END test;