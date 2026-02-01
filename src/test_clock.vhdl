library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cpu_tb is
end cpu_tb;

architecture sim of cpu_tb is
    signal testing_clock : STD_LOGIC := '0';
begin
    uut: entity work.cpu
        port map (
            clock => testing_clock
        );

    clk_process: process
    begin
        while true loop
            testing_clock <= '0';
            wait for 5 ns;
            testing_clock <= '1';
            wait for 5 ns;
        end loop;
    end process;
end sim;
