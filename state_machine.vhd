-- S26 ECE495 Lab3
library ieee;
use ieee.std_logic_1164.all;

library lpm;       -- Library for lpm_counter to create the clock delay (L3 p12)
use lpm.lpm_components.all;

entity state_machine is
    port (
        reset, clk, left, right, hazard, brake : in std_logic; -- Control inputs
        left_lights, right_lights : out std_logic_vector(2 downto 0) -- 3-bit LED vectors (L3 p14)
    );
end state_machine;

architecture behavior of state_machine is
    -- 10 states for sequential turns, alternating hazard, and brake
    type statetype is (IDLE, L1, L2, L3, R1, R2, R3, HAZ_L, HAZ_R, BRK_ST);
    signal state, next_state : statetype := IDLE;
    
    -- Signal for the ~1Hz slowed-down clock (L3 p12)
    signal clk2 : std_logic; 
begin

    -- Clock divider: slows 50MHz clock to visible speed (L3 p12)
    Delay: lpm_counter 
        generic map (lpm_width => 25)
        port map (clock => clk, cout => clk2);

    -- Next State Logic and Output Process
    ns_process: process (state, left, right, hazard, brake)
    begin
        -- Default assignments
        next_state <= state;
        left_lights <= "000";
        right_lights <= "000";

        case state is
            when IDLE =>
                if hazard = '1' then next_state <= HAZ_L;
                elsif left = '1' then next_state <= L1;
                elsif right = '1' then next_state <= R1;
					 elsif brake = '0' then next_state <= BRK_ST;
                else next_state <= IDLE;
                end if;
					 
            -- Left Turn Sequence (L3 p5)
            when L1 => -- Left Turn Sequence
					left_lights <= "001";
					next_state <= L2;
					if left = '0' and hazard = '0' and brake = '1' then
						next_state <= IDLE;
					elsif brake = '0' then
						next_state <= BRK_ST;
					elsif hazard = '1' and brake = '1' then
						next_state <= HAZ_L;
					end if;
            when L2 => 
                left_lights <= "011"; next_state <= L3;
					if left = '0' and hazard = '0' and brake = '1' then
						next_state <= IDLE;
					elsif brake = '0' then
						next_state <= BRK_ST;
					elsif hazard = '1' and brake = '1' then
						next_state <= HAZ_L;					 
						end if;
            when L3 => 
                left_lights <= "111"; next_state <= IDLE;
					if left = '0' and hazard = '0' and brake = '1' then
						next_state <= IDLE;
					elsif brake = '0' then
						next_state <= BRK_ST;
					elsif hazard = '1' and brake = '1' then
						next_state <= HAZ_L;
					 end if;

            -- Right Turn Sequence (L3 p6)
            when R1 => 
                right_lights <= "100"; next_state <= R2;
					if right = '0' and hazard = '0' and brake = '1' then
						next_state <= IDLE;
					elsif brake = '0' then
						next_state <= BRK_ST;
					elsif hazard = '1' and brake = '1' then
						next_state <= HAZ_L;
					 end if;
            when R2 => 
                right_lights <= "110"; next_state <= R3;
					if right = '0' and hazard = '0' and brake = '1' then
						next_state <= IDLE;
					elsif brake = '0' then
						next_state <= BRK_ST;
					elsif hazard = '1' and brake = '1' then
						next_state <= HAZ_L;
					 end if;
            when R3 => 
                right_lights <= "111"; next_state <= IDLE;
					if right = '0' and hazard = '0' and brake = '1' then
						next_state <= IDLE;
					elsif brake = '0' then
						next_state <= BRK_ST;
					elsif hazard = '1' and brake = '1' then
						next_state <= HAZ_L;
					 end if;
					 
            -- Alternating Hazard Loop (L3 p7)
            when HAZ_L => 
                left_lights <= "111"; next_state <= HAZ_R;
					 if brake = '0' then next_state <= BRK_ST;
					 elsif hazard = '0' and brake = '1' then next_state <= IDLE;
					 end if;
					 
            when HAZ_R => 
                right_lights <= "111"; 
                if hazard = '1' and brake = '1' then next_state <= HAZ_L; 
					 elsif brake = '0' then next_state <= BRK_ST;
					 elsif hazard = '0' and brake = '1' then next_state <= IDLE;
					 -- else next_state <= IDLE;
                end if;

            -- Steady Brake state (L3 p8)
            when BRK_ST =>
                left_lights <= "111"; right_lights <= "111";
                if brake = '1' then next_state <= IDLE; end if;
            when others =>
                next_state <= IDLE;
        end case;
    end process ns_process;

    -- Sequential State Update Process
    clk_process: process
    begin
        -- Driven by the delayed 1Hz clock (L3 p12)
        wait until (rising_edge(clk2));
        if reset = '1' then
            state <= IDLE;
        else
            state <= next_state;
        end if;
    end process clk_process;
end behavior;