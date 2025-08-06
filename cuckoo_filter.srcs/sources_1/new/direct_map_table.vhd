----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/17/2025 02:12:42 PM
-- Design Name: 
-- Module Name: direct_map_table - arch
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

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity direct_map_table is
port(
clk, rst : in std_logic;
inc_signal : in std_logic;
rule_id : in std_logic_vector(13 downto 0);
expected_pos : out std_logic_vector(4 downto 0)
);
end direct_map_table;
architecture arch of direct_map_table is
type table_type is array(0 to 10000) of std_logic_vector(5 downto 0);
signal direct_table: table_type;
signal exp_pos, next_ep : signed(5 downto 0);
begin

-- sync process 
sync : process(clk, rst)
begin 
    if(rst = '1') then 
        for ind in 0 to 10000 loop
            direct_table(ind) <= (0 => '1' , 5 => '1' , others=>'0');
        end loop;
    elsif(rising_edge(clk)) then
        direct_table(TO_INTEGER(UNSIGNED(rule_id))) <= std_logic_vector(next_ep);
        exp_pos <= SIGNED(direct_table(TO_INTEGER(UNSIGNED(rule_id))));
    end if;
end process sync;

--signal next
next_exp_pos_cnt : process(inc_signal, rule_id)
begin
next_ep <= exp_pos;
    if(inc_signal = '1') then
        next_ep <= next_ep+1;
    end if;
end process next_exp_pos_cnt;

--output assign

expected_pos <= direct_table(TO_INTEGER(UNSIGNED(rule_id)))(4 downto 0);
end arch;
