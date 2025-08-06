----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/21/2025 09:43:49 PM
-- Design Name: 
-- Module Name: cuckoo_hash_table - Behavioral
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

entity cuckoo_hash_table is
generic(
wid : integer := 8;
n_bits : integer := 4;
pos_W : integer := 4
);
port(
clk, rst : in std_logic;
en : in std_logic;
hash1 : in std_logic_vector(wid-1 downto 0);
hash2 : in std_logic_vector(wid-1 downto 0);
incr : in std_logic;
pos : out std_logic_vector( pos_w-1 downto 0)
);
end cuckoo_hash_table;
architecture Behavioral of cuckoo_hash_table is
type std_logic_2d is array(0 to 511) of std_logic_vector(pos_w-1 downto 0);
signal cuckoo_table : std_logic_2d;
signal h1_col : std_logic;
begin

h1_col <= '1' when (TO_INTEGER(signed(cuckoo_table(TO_INTEGER(unsigned(hash1))) )) /= -1) else '0';


process

end Behavioral;
