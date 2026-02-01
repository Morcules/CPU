entity alu is
    Port (
        REG_0 : in STD_LOGIC_VECTOR(31 downto 0);
        REG_1 : in STD_LOGIC_VECTOR(31 downto 0);
        IR : in STD_LOGIC_VECTOR(31 downto 0);
        RES : out STD_LOGIC_VECTOR(31 downto 0)
    );
end alu;

architecture Behavioral of alu is
begin
    process(clock)
    begin
        if rising_edge(clock) then
            case IR(31 downto 0) is
                when x"0" =>
                    RES <= std_logic_vector(unsigned(REG_0) + unsigned(REG_1));
                when x"1" =>
                    RES <= std_logic_vector(unsigned(REG_0) - unsigned(REG_1));
            end case;
        end if;
    end process;
end Behavioral;
