----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:45:33 06/22/2014 
-- Design Name: 
-- Module Name:    Mux - Behavioral 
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

entity Mux is
    port( sel : in std_logic; 
	       dda_x : in std_logic_vector(3 downto 0);
			 dda_y : in std_logic_vector(3 downto 0);
			 bresenham_x : in std_logic_vector(3 downto 0);
			 bresenham_y : in std_logic_vector(3 downto 0);
			 dda_wr : in std_logic;
			 bresenham_wr : in std_logic;
			 x_last : out std_logic_vector(3 downto 0);
			 y_last :out std_logic_vector(3 downto 0);
			 wr : out std_logic 
			 );
			 
			 
end Mux;

architecture Behavioral of Mux is

begin
process(sel,dda_x,dda_y,bresenham_x,bresenham_y,dda_wr,bresenham_wr)
begin 
case sel  is 
when '0'=>
     x_last<=dda_x;
	  y_last<=dda_y;
	  wr<=dda_wr;
when '1'=>
     x_last<=bresenham_x;
	  y_last<=bresenham_y;
	  wr<=bresenham_wr;	  
when others=>
     x_last<="1111";
	  y_last<="1111";
	  wr<='0';
end case;
end process;
end Behavioral;

