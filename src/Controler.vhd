----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:38:22 06/21/2014 
-- Design Name: 
-- Module Name:    Controler - Behavioral 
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
use IEEE.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Controler is
                   port( clk : in std_logic ;
						       rst : in std_logic ;
								 dda_done : in std_logic ;
								 bresenham_done : in std_logic ;
								 sel : in std_logic ;
							    x_user : in std_logic_vector(3 downto 0);
								 y_user : in std_logic_vector(3 downto 0);
								 ack : out std_logic ;
						       dda_en : out std_logic ;
								 Bresenham_en : out std_logic ;
								 rd_en : out std_logic ;
								 x : out std_logic_vector(3 downto 0);	
                         y : out std_logic_vector(3 downto 0)
								 );
end Controler;

architecture Behavioral of Controler is

begin
process(clk,rst,sel) 
 type array1 is array (0 to 4) of std_logic_vector(3 downto 0);
constant x1 : array1 := ("0110", "1000", "1011", "1100", "0000");
constant y1 : array1 := ("0011", "1010", "1001", "1100", "0100");
variable count : std_logic_vector(2 downto 0) := "000";
variable cnt : std_logic := '0';

begin
      if rst='1' then
		dda_en<='0';
		bresenham_en<='0';
		rd_en<='0';
		count:="000";
      elsif(clk'event and clk='1') then 
		           if count <"111" then 
		                            case sel is 
		                               when '0' =>
													 dda_en<='1';
													 bresenham_en<='0';
		                               when '1' =>
													 dda_en<='0';
													 bresenham_en<='1';
											    when others=>
													 dda_en<='0';
													 bresenham_en<='0';
									        end case ;
							     case count is
								      when "000" =>
											 x<=x1(0);
											 y<=y1(0);
									   when "001" =>
											 x<=x1(1);
											 y<=y1(1);
										when "010" =>
											 x<=x1(2);
											 y<=y1(2);
										when "011" =>
											 x<=x1(3);
											 y<=y1(3);
										when "100" =>
											 x<=x1(4);
											 y<=y1(4);
										when"101"=>
										    x<=x_user;
											 y<=y_user;
										when others =>
											 x<=x1(0);
											 y<=y1(0);
								end case ; 
					if((dda_done='1' or bresenham_done='1') and (cnt='0')) then 
					   count:=count+"001";
					   cnt:='1';
					   ack<='1';
					else 
					   ack<='0';
					   cnt:='0';
					end if ;
				else
				    rd_en<='1';
					 dda_en<='0';
				    bresenham_en<='0';
				end if;
			end if;
		end process ; 
		

end Behavioral;

