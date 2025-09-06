----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    08:45:05 06/22/2014 
-- Design Name: 
-- Module Name:    DDA - Behavioral 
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
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DDA is
             port(clk : in std_logic ; 
				      rst : in std_logic ; 
                  dda_en : in std_logic ;
                  x_in : in std_logic_vector(3 downto 0); 
 						y_in : in std_logic_vector(3 downto 0);
						ready : in std_logic; 
						xy_ack : in std_logic;
                  dda_done : out std_logic; 
						wr : out std_logic; 
						x_new : out std_logic_vector(3 downto 0);
						y_new : out std_logic_vector(3 downto 0)
						);

end DDA;

architecture Behavioral of DDA is
type state is  (s0,s1,s2,s3,s4,s5,s6,s7);
signal current : state:=s0;
begin

process(clk,current,dda_en)
 variable steps : std_logic_vector(4 downto 0);
 variable x_inc : std_logic_vector(4 downto 0);
 variable y_inc : std_logic_vector(4 downto 0);
 variable x : std_logic_vector(4 downto 0);
 variable y : std_logic_vector(4 downto 0);
 variable i : std_logic_vector(4 downto 0);
 variable temp : std_logic_vector(4 downto 0);
 variable temp_high : std_logic;

  begin
         if(dda_en = '1') then
			                if(clk'event and clk = '1') then
								                             case current is
																	      when s0 =>
																				    temp := '0'& x_in;
																				    current <= s1;
																			when s1=>
																				    dda_done <= '0';
																					 temp := '0' & x_in;
																					 if y < x then
																					    steps := '0' & x_in;
																					 else
																					    steps := '0' & y_in;
																					 end if;
																				      i := "00000";
																					 if rst = '1' then
																					   current <= s1;
																					 else
																					   current <= s2;
																					end if;
																			when s2 =>
																			       temp := temp + (not(steps) + '1');
																					 temp_high := temp(3 + 1);
																					 i := i + '1';
																					   if rst = '1' then
																						  current <= s1;
																						elsif (temp < x_in) or (temp_high = '1') then
																						  x_inc := i;
																						  temp := '0' & y_in;
																						  i :=  "00000";
																						  current <= s3;
																						else
																						  current <= s2;
																						end if;
																			when s3 =>
																			        temp := temp + (not(steps) + '1');
																			        temp_high := temp(3 + 1);
																			        i := i + '1';
																			          if rst = '1' then
																				          current <= s1;
																						 elsif (temp < y_in) or (temp_high = '1') then
																						    y_inc := i;
																							 current <= s4;  
																						 else
																						    current <= s3;
																						 end if;
																			when s4 =>
																			       x := "00000";
																					 y := "00000";
																					 x_new <= "0000";
																					 y_new <= "0000";
																					 i := "00000";
 																					     if rst = '1' then
 																						     current <= s1;
																						  else
																						     current <= s5;
																						  end if;
																			when s5 =>
																			          if rst = '1' then
																						     current <= s1;
																						 elsif i < steps then
																						    if x < ('0' & x_in) then
																							     x := x + x_inc;
																						    end if;
																						      if y < ('0' & y_in) then
																							     y := y + y_inc;
																						      end if;
																						         i := i + '1';
																								   current <= s6;
																						 else
																							   dda_done <= '1';
																								current <= s7;
																						end if;
																			when s6 =>
																			      wr <= '1';
																			      x_new <= x(3 downto 0);
																					y_new <= y(3 downto 0);
																					    if rst = '1' then
																						    current <= s1;
																						 elsif ready = '0' then
																						    current <= s6;
																						 else
																						    current <= s5;
																						 end if;
																			when s7=>
																			      dda_done <= '1';
																					   if ((rst = '1') or (xy_ack = '1')) then
																						    current <= s1;
																							 dda_done <= '0';
																						else
																						    current <= s7;
																							 dda_done <= '1';
																						end if;
																	end case;
									end if;
						else
						  dda_done <= '0';
						  wr <= '0';
			         end if;
		end process;
end behavioral;





