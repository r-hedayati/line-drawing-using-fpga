----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    11:47:24 06/22/2014 
-- Design Name: 
-- Module Name:    Bresenham - Behavioral 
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
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Bresenham is
 port(            clk : in std_logic ; 
				      rst : in std_logic ; 
                  bresenham_en : in std_logic ;
                  x_in : in std_logic_vector(3 downto 0); 
 						y_in : in std_logic_vector(3 downto 0);
						ready : in std_logic; 
						xy_ack : in std_logic;
                  bresenham_done : out std_logic; 
						wr : out std_logic; 
						x_new : out std_logic_vector(3 downto 0);
						y_new : out std_logic_vector(3 downto 0)
				);
end Bresenham;

architecture Behavioral of Bresenham is
type state is (s0,s1,s2,s3,s4,s5,s6);
signal current : state :=s0;

begin
process(clk,rst,current)
variable d : std_logic_vector(4 downto 0); 
variable x1 : std_logic_vector(4 downto 0);
variable y1 : std_logic_vector(4 downto 0);
variable temp : std_logic_vector(4 downto 0);
variable temp2 : std_logic_vector(4 downto 0);
variable temp3 : std_logic_vector(4 downto 0);
variable dx : std_logic_vector(4 downto 0);
variable x : std_logic_vector(4 downto 0);
variable dy : std_logic_vector(4 downto 0);
variable y : std_logic_vector(4 downto 0);

begin
        if(bresenham_en = '1') then
                            if(clk'event and clk = '1') then
                                   case current is
                                             when s0 =>
                                             current <= s1;

                                             when s1 =>
													      x1 := "00000";
                                             y1 := "00000";

                                        if x_in >= y_in then
                                             dx := '0' & x_in;
                                             x := x1;
                                             dy := '0' & y_in;
                                             y := y1;
                                          else
                                            dx := '0' & y_in;
                                            x := y1;
                                            dy := '0' & x_in;
                                            y := x1;
                                        end if;
                                              d := dy - dx;
                                               if rst = '1' then
                                                     current <= s1;
                                                else
                                                     current <= s2;
                                                end if;
                                            when s2 =>
                                                 if x_in >= y_in then
                                                     x1 := x;
                                                     y1 := y;
                                                     temp2 := '0' & x_in;
                                                 else
                                                    y1 := x;
                                                    x1 := y;
                                                    temp2 := '0' & y_in;
                                                 end if;
                                               if rst = '1' then
                                                      current <= s1;
                                                     elsif (x /= temp2) then
                                                      current <= s3;
                                                     else
                                                     current <= s5;
                                               end if;
                                            when s3 =>
                                                  wr <= '1';
                                                  x_new <= x1(3 downto 0);
                                                  y_new <= y1(3 downto 0); 
																     if rst = '1' then
																       current <= s1;
                                                       elsif ready = '0' then
																		  current <= s3;
																		 else
																			current <= s4;
																	   end if;
															when s4 =>	
															      if (d(4) = '1') then
																	    temp := dy; 
																   else
																	     temp := dy - dx;
																		  y := y + "00001";
																   end if;
																	x := x + "00001";
																	d := d + (temp(3 downto 0) & '0');
 																	   if rst = '1' then
																		   current <= s1;
																	   else
																		   current <= s2;
																      end if;
																when s5 =>
																     wr <= '1';
																	  x_new <= x1(3 downto 0);
																	  y_new <= y(3 downto 0);
																	    if rst = '1' then
																	      current <= s1;
																	  elsif ready = '0' then
																	    else
																		   current <= s6;
																		 end if;
																when s6 =>
																     if ((rst = '1') or (xy_ack = '1')) then
																	       current <= s1;
																			 bresenham_done <= '0';
																	   else
																		    current <= s6;
																			 bresenham_done <= '1';
																		end if;
												end case;
							end if; 
                 else
                   bresenham_done <= '0';
                   wr <= '0';
           end if; 
    end process;
end behavioral;



