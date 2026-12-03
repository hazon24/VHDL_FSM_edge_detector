----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.12.2026 09:09:48
-- Design Name: 
-- Module Name: EdgeDetector - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity EdgeDetector is
    Port (
        clk : in std_logic;
        reset : in std_logic;
        signal_in : in std_logic;
        
        upEdge : out std_logic;
        downEdge : out std_logic
    );
end EdgeDetector;

architecture Behavioral of EdgeDetector is

    type state_type is (
        IDLE,
        WAITING_UP,
        WAITING_DOWN,
        UP_DETECTED,
        DOWN_DETECTED
    );

    signal new_state : state_type;
    signal old_state : state_type;

begin
    
    process(signal_in, old_state)
        begin
            case old_state is
                when IDLE =>
                    if signal_in = '1' then
                        new_state <= WAITING_DOWN;
                    else
                        new_state <= WAITING_UP;
                    end if;
                
                when WAITING_UP =>
                    if signal_in = '1' then 
                        new_state <= UP_DETECTED;
                    else
                        new_state <= WAITING_UP;
                    end if;
                
                when WAITING_DOWN =>
                    if signal_in = '1' then
                        new_state <= WAITING_DOWN;
                    else 
                        new_state <= DOWN_DETECTED;
                    end if;
                
                when UP_DETECTED =>
                    if signal_in = '1' then
                        new_state <= WAITING_DOWN;
                    else
                        new_state <= DOWN_DETECTED;
                    end if;
               
                when DOWN_DETECTED =>
                    if signal_in = '1' then 
                        new_state <= UP_DETECTED;
                    else 
                        new_state <= WAITING_UP;
                    end if;
                           
            end case;
    end process;
    
    process(clk, reset, new_state)
        begin
            if reset = '1' then
                old_state <= IDLE;
            elsif rising_edge(clk) then
                old_state <= new_state;
            end if;
    end process;
        
    process(old_state)
        begin
            upEdge <= '0';
            downEdge <= '0';
            
            case old_state is
                when UP_DETECTED =>
                    upEdge <= '1';
                
                when DOWN_DETECTED =>
                    downEdge <= '1';
                    
                when others =>
                    null;
            end case;
    end process;
    
end Behavioral;
