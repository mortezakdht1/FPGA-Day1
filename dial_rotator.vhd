library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dial_rotator is
    generic (
        MAX_LINES : natural := 20
    );
    port (
        clk        : in  std_logic;
        reset_n     : in  std_logic;
        dir_in      : in  std_logic;              -- '0' = Left, '1' = Right !! 
        step_in     : in  unsigned(6 downto 0);
        valid       : in  std_logic;
        position_out: out unsigned(6 downto 0);
        hit_count  : out unsigned(7 downto 0)
    );
end entity;

architecture DAY1 of dial_rotator is
    signal position : integer range 0 to 99 := 50;
    signal hits     : unsigned(7 downto 0) := (others => '0');
begin

    process(clk, reset_n)
        variable new_position : integer range 0 to 99;
    begin
        if reset_n = '0' then
            position <= 50;
            hits     <= (others => '0');

        elsif rising_edge(clk) then
            if valid = '1' then
                if dir_in = '0' then  -- 0 = Left, 1 = Right
                    new_position := (position - TO_INTEGER(step_in) + 10000) mod 100;
               else
                    new_position := (position + TO_INTEGER(step_in)) mod 100;
                end if;

                position <= new_position;

                if new_position = 0 then
                    hits <= hits + 1;
                end if;
          end if;
      end if;
   end process;

    position_out <= TO_UNSIGNED(position, 7);  -- 7 bits to hold 0..99
    hit_count    <= hits;

end architecture;
