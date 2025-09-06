----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:00:48 06/21/2014 
-- Design Name: 
-- Module Name:    User - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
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
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity User is
port( 
      enable : in std_logic ; 
      rst : in std_logic ;  
		Usersel : in std_logic ; --select which algorithm used
		selo : out std_logic ; 
		rsto : out std_logic 
      );
		
end User;

architecture Behavioral of User is

begin
       process(enable,rst,usersel)
		 begin
		      if rst='1' then 
		                  rsto<='1';
								  elsif enable='1' then  
								                        rsto<='0';
								                        selo<=usersel;
					      end if;
			end process;
end Behavioral;

