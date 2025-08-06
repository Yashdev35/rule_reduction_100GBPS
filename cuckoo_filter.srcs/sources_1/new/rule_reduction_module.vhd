----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/06/2025 05:09:39 PM
-- Design Name: 
-- Module Name: rule_reduction - arch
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

entity rule_reduction is
port(
clk, rst : in std_logic;
rule_id : in std_logic_vector(13 downto 0);
cur_pos : in std_logic_vector(4 downto 0);
last_st : in std_logic;
--output 
send_fm : out std_logic
);
end rule_reduction;
architecture arch of rule_reduction is
signal expected_pos : std_logic_vector(4 downto 0);
signal inc_signal : std_logic;
signal pos_match : std_logic;
signal rst_rule_id : std_logic;
signal last_pos_module_op : std_logic;
begin

--componenet import 
--only string in the rule
unit_last_pos : entity work.last_pos(arch)
port map(
rule_id => rule_id,
cur_pos => cur_pos,
last_st => last_st,
send_fm => last_pos_module_op
);

-- direct mapping table
unit_direct_table_map : entity work.direct_map_table(arch)
port map(
clk => clk,
rst => rst,
inc_signal => inc_signal,
rst_signal => rst_rule_id,
rule_id => rule_id,
expected_pos => expected_pos
);

--signal assignment
pos_match <= '1' when(cur_pos = expected_pos) else '0';
rst_rule_id <= last_st;
inc_signal <= '1' when(cur_pos = expected_pos and last_st = '0') else '0';

--output signal 
send_fm <= '1' when (last_pos_module_op = '1' or (pos_match = '1' and last_st = '1')) else '0';
end arch;
