library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_dial_rotator is
end;

architecture sim of tb_dial_rotator is

    constant NUM_CMDS : integer := 10;

    -- DUT signals
    signal clk          : std_logic := '0';
    signal reset_n      : std_logic := '0';
    signal dir_in       : std_logic := '0';                      -- 0=L, 1=R !
    signal step_in      : unsigned(6 downto 0) := (others => '0');
    signal valid        : std_logic := '0';
    signal position_out : unsigned(6 downto 0);
    signal hit_count    : unsigned(7 downto 0);

    -- command arrays
    type dir_array  is array(0 to NUM_CMDS-1) of std_logic;
    type step_array is array(0 to NUM_CMDS-1) of unsigned(6 downto 0);

    -- Directions: L L R L R L L L R L  => 0 0 1 0 1 0 0 0 1 0 !! 
    constant cmds_dir : dir_array :=
        ('0','0','1','0','1','0','0','0','1','0');

   
    constant cmds_steps : step_array :=
        (to_unsigned(68,7), to_unsigned(30,7), to_unsigned(48,7),
         to_unsigned(5,7),  to_unsigned(60,7), to_unsigned(55,7),
         to_unsigned(1,7),  to_unsigned(99,7), to_unsigned(14,7),
         to_unsigned(82,7));

begin

    
    dut: entity work.dial_rotator
        port map (
            clk          => clk,
            reset_n      => reset_n,
            dir_in       => dir_in,
            step_in      => step_in,
            valid        => valid,
            position_out => position_out,
            hit_count    => hit_count
        );

    
    clk <= not clk after 5 ns;

  
    process
    begin
     
        reset_n <= '0';
        wait for 30 ns;
        reset_n <= '1';
        wait for 20 ns;

   
        for i in 0 to NUM_CMDS-1 loop
            wait until rising_edge(clk);
            dir_in  <= cmds_dir(i);
            step_in <= cmds_steps(i);
            valid   <= '1';

            wait until rising_edge(clk);
            valid <= '0'; 
        end loop;

     
        wait for 50 ns;

        report "Simulation finished. Hits at zero = " &
               integer'image(to_integer(hit_count));

        wait;
    end process;

end architecture;
