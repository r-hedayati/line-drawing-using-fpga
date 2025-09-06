--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   12:15:12 06/29/2014
-- Design Name:   
-- Module Name:   Linetb2.vhd
-- Project Name:  LineAlgorithm
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: LineAlgorithm
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY Linetb2 IS
END Linetb2;
 
ARCHITECTURE behavior OF Linetb2 IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT LineAlgorithm
    PORT(
         clk : IN  std_logic;
         start : IN  std_logic;
         reset_in : IN  std_logic;
         Algorithm_select : IN  std_logic;
         x : IN  std_logic_vector(3 downto 0);
         y : IN  std_logic_vector(3 downto 0);
         pixel : OUT  std_logic_vector(7 downto 0);
         blankn : OUT  std_logic;
         Rdn : OUT  std_logic;
         Wrn : OUT  std_logic;
         RAMDACD : INOUT  std_logic_vector(7 downto 0);
         Rs : INOUT  std_logic_vector(2 downto 0);
         hsync : OUT  std_logic;
         vsync : OUT  std_logic;
         triste : OUT  std_logic;
         rramce : OUT  std_logic;
         pixelclk : OUT  std_logic;
         bit_out : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal start : std_logic := '0';
   signal reset_in : std_logic := '0';
   signal Algorithm_select : std_logic := '0';
   signal x : std_logic_vector(3 downto 0) := (others => '0');
   signal y : std_logic_vector(3 downto 0) := (others => '0');

	--BiDirs
   signal RAMDACD : std_logic_vector(7 downto 0);
   signal Rs : std_logic_vector(2 downto 0);

 	--Outputs
   signal pixel : std_logic_vector(7 downto 0);
   signal blankn : std_logic;
   signal Rdn : std_logic;
   signal Wrn : std_logic;
   signal hsync : std_logic;
   signal vsync : std_logic;
   signal triste : std_logic;
   signal rramce : std_logic;
   signal pixelclk : std_logic;
   signal bit_out : std_logic;

   -- Clock period definitions
   constant clk_period : time := 10 ns;
   constant pixelclk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: LineAlgorithm PORT MAP (
          clk => clk,
          start => start,
          reset_in => reset_in,
          Algorithm_select => Algorithm_select,
          x => x,
          y => y,
          pixel => pixel,
          blankn => blankn,
          Rdn => Rdn,
          Wrn => Wrn,
          RAMDACD => RAMDACD,
          Rs => Rs,
          hsync => hsync,
          vsync => vsync,
          triste => triste,
          rramce => rramce,
          pixelclk => pixelclk,
          bit_out => bit_out
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
 
   pixelclk_process :process
   begin
		pixelclk <= '0';
		wait for pixelclk_period/2;
		pixelclk <= '1';
		wait for pixelclk_period/2;
   end process;
start<='1';
reset_in<='1','0' after 5 ns ; 
Algorithm_select<='0';
x<="0001";
y<="0100";

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      wait for 100 ns;	

      wait for clk_period*10;

      -- insert stimulus here 

      wait;
   end process;

END;
