----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:45:10 06/23/2014 
-- Design Name: 
-- Module Name:    Picture_Output - Behavioral 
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
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Picture_Output is
port( clk : in std_logic ;
      rst : in std_logic ;
		rd : in std_logic ;
		wr : in std_logic ;
		x_in : in std_logic_vector(3 downto 0) ;
		Y_in : in std_logic_vector(3 downto 0) ;
		XY_out : out std_logic ;
		ready : out std_logic 
		);
	
end Picture_Output;

architecture Behavioral of Picture_Output is
type state is (s0,s1,s2,s3);
type mem is array (0 to 15) of std_logic;
type mem1 is array (0 to 15) of mem ;
signal current : state:=s0 ;
signal memory : mem1 ; 

begin
process(clk , rd ) 
variable x : integer :=0 ; 
variable y : integer :=0 ; 
begin 
   if (rd='1') then
           if (clk'event and clk ='1') then 
           case current is 
              when s0=>
                      current<=s1;
              when s1=>
                      x :=0;
							 y :=0;
							 if (rst='1') then 
                      current<=s1;
							 else 
							  current<=s2;
							end if ;
				  when s2=> 
				           xy_out<=memory (x) (y);
							 if rst='1' then 
							         current<=s1;
							   elsif 14<y then 
                            current<=s3;							 
							 elsif 14<x then 
                          y := y + 1;
                           x := 0;
                           current<= s2;
                         else
                         x := x + 1;
								current <= s2;
                      end if;
               when s3 =>
                     if rst = '1' then
                          current <= s1;
                      else
                         current <= s3;
                      end if;
            end case;
          end if;
     end if;
end process;

    process (clk, wr)
    variable delay : std_logic := '0';
    begin
    if (rst = '0') then
            if (clk'event and clk = '1') then
                  if (wr = '1') and (delay = '0') then
                             memory (CONV_INTEGER(y_IN)) (CONV_INTEGER(x_in)) <= '0';
                               delay := '1';
                               ready <= '0';
                             else
                               delay := '0';
                               ready <= '1';
	               end if;
            end if;
       else
       memory (0) <= X"FFFF"; 
		 memory (1) <= X"FFFF";
		 memory (2) <= X"FFFF";
       memory (4) <= X"FFFF";
		 memory (5) <= X"FFFF";
		 memory (6) <= X"FFFF";
		 memory (7) <= X"FFFF";
		 memory (8) <= X"FFFF";
		 memory (9) <= X"FFFF";
		 memory (10) <= X"FFFF";
		 memory (11) <= X"FFFF";
		 memory (12) <= X"FFFF";
		 memory (13) <= X"FFFF";
		 memory (14) <= X"FFFF";
		 memory (15) <= X"FFFF";
		 
     end if;
  end process;
end behavioral;


