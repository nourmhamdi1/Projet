----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.10.2025 08:40:05
-- Design Name: 
-- Module Name: lena_dupliq - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity lena_dupliq is
  port (
    CLK            : in  std_logic;
     RST            : in  std_logic;  
    DATA_AVAILABLE : in  std_logic;
    I1             : in  std_logic_vector(7 downto 0);
    O1             : out std_logic_vector(7 downto 0)
  );
end lena_dupliq;

architecture rtl of lena_dupliq is
begin
  process (CLK, RST)
  begin
    if RST = '1' then
      O1 <= (others => '0');
      
    elsif rising_edge(CLK) then
      if DATA_AVAILABLE = '1' then
        O1 <= I1;  -- copie 
      end if;
    end if;
  end process;
end rtl;
