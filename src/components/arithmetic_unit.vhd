library ieee;
use ieee.std_logic_1164.all;

entity arithmetic_unit is
	port (
		a, b : in std_logic_vector(5 downto 0);
		ctrl : in std_logic; -- 0: soma; 1: subtracao
		s : out std_logic_vector(5 downto 0);
		cout: out std_logic;
		overflow : out std_logic
	);
	
end entity;

architecture structural of arithmetic_unit is
    signal c : std_logic_vector(6 downto 0);
    signal b_xor : std_logic_vector(5 downto 0);
begin
    c(0) <= ctrl;
    bits: for i in 0 to 5 generate
        b_xor(i) <= b(i) xor ctrl;
        adder: entity work.full_adder
            port map(a(i), b_xor(i), c(i), s(i), c(i+1));
    end generate;
    cout <= c(6);
    overflow <= c(6) xor c(5);
end architecture;
