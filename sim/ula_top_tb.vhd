library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.all;

entity ula_top_tb is end entity;
architecture test of ula_top_tb is
    signal a,b,s : std_logic_vector(5 downto 0) := (others => '0');
    signal sel : std_logic_vector(3 downto 0) := (others => '0');
    signal ov,z,n,eq,lt,sign_a,sign_b : std_logic;
    signal ad,au,bd,bu,ss,sd,su : std_logic_vector(6 downto 0);
    type digits_t is array (0 to 9) of std_logic_vector(6 downto 0);
    constant digits : digits_t := ("1000000","1111001","0100100","0110000","0011001",
                                  "0010010","0000010","1111000","0000000","0010000");
    function bit_of(v : boolean) return std_logic is
    begin
        if v then return '1'; else return '0'; end if;
    end function;
begin
    dut: entity work.ula_top
        port map(a,b,sel,s,ov,z,n,eq,lt,sign_a,ad,au,sign_b,bd,bu,ss,sd,su);
    process
        variable expected, wrapped : integer;
        variable overflow_expected : boolean;
    begin
        for i in -32 to 31 loop
            for j in -32 to 31 loop
                a <= std_logic_vector(to_signed(i,6));
                b <= std_logic_vector(to_signed(j,6));
                for op in 0 to 15 loop
                    sel <= std_logic_vector(to_unsigned(op,4));
                    case op is
                        when 0 => expected := i+j;
                        when 1 => expected := i-j;
                        when 2 => expected := to_integer(to_signed(i,6) or to_signed(j,6));
                        when 3 => expected := to_integer(to_signed(i,6) and to_signed(j,6));
                        when 4 => expected := -i-1;
                        when 5 => expected := -j-1;
                        when 6 => expected := i*2;
                        when 7 => expected := to_integer(shift_right(to_signed(i,6),1));
                        when 8 => expected := i;
                        when 9 => expected := j;
                        when 10 => expected := j*2;
                        when 11 => expected := to_integer(shift_right(to_signed(j,6),1));
                        when 12 => expected := i+1;
                        when 13 => expected := i-1;
                        when others => expected := 0;
                    end case;
                    overflow_expected := expected < -32 or expected > 31;
                    wrapped := ((expected + 32) mod 64) - 32;
                    wait for 10 ns;
                    assert signed(s) = to_signed(wrapped,6)
                        report "Resultado incorreto, opcode " & integer'image(op) severity failure;
                    assert ov = bit_of(overflow_expected) and z = bit_of(wrapped = 0)
                        and n = bit_of(wrapped < 0) and eq = bit_of(i = j) and lt = bit_of(i < j)
                        report "Flags incorretas, opcode " & integer'image(op) severity failure;
                    assert sign_a = bit_of(i < 0) and ad = digits(abs(i)/10) and au = digits(abs(i) mod 10)
                        and sign_b = bit_of(j < 0) and bd = digits(abs(j)/10) and bu = digits(abs(j) mod 10)
                        and sd = digits(abs(wrapped)/10) and su = digits(abs(wrapped) mod 10)
                        report "Display incorreto" severity failure;
                    if wrapped < 0 then
                        assert ss = "0111111" severity failure;
                    else
                        assert ss = "1111111" severity failure;
                    end if;
                end loop;
            end loop;
        end loop;
        report "65536 vetores verificados";
        finish;
    end process;
end architecture;
