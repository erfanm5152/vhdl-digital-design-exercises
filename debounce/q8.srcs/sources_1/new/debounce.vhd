library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity debounce is
    generic (
        DEBOUNCE_DELAY : integer := 5
    );
    Port ( clk : in STD_LOGIC;
           button : in STD_LOGIC;
           debounced_button : out STD_LOGIC);
end debounce;

architecture Behavioral1 of debounce is

    signal counter   : integer range 0 to DEBOUNCE_DELAY;
    signal button_state : std_logic;
    signal button_state_prev : std_logic;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            button_state_prev <= button;
            if button /= button_state_prev then
                counter <= 0;
            elsif counter = DEBOUNCE_DELAY - 1 then
                button_state <= button;
                debounced_button <= button;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
end Behavioral1;

architecture Behavioral2 of debounce is
    signal temp1,temp2,temp3: std_logic;
begin
    process(clk) begin
        if rising_edge(clk) then
            temp1 <= button;
            temp2 <= temp1;
            temp3 <= temp2;
        end if;
    end process;
    debounced_button <= temp1 and temp2 and temp3;
end Behavioral2;
