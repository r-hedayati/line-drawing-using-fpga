----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:15:40 06/27/2014 
-- Design Name: 
-- Module Name:    LineAlgorithm - Behavioral 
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
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity LineAlgorithm is
port ( clk : in std_logic ; 
       start : in std_logic ; 
		 reset_in : in std_logic ; 
		 Algorithm_select : in std_logic ;
       x : in std_logic_vector (3 downto 0) ; 
       y : in std_logic_vector (3 downto 0) ; 
		 pixel : out std_logic_vector (7 downto 0) ;
		 blankn : out std_logic ;
		 Rdn : out std_logic ;
		 Wrn : out std_logic ;
		 RAMDACD : inout std_logic_vector(7 downto 0) ;
		 Rs : inout std_logic_vector(2 downto 0) ;
		 hsync : out std_logic ;
		 vsync : out std_logic ;
		 triste : out std_logic ;
		 rramce : out std_logic ;
		 pixelclk : out std_logic ;
		 bit_out : out std_logic 
		 );
end LineAlgorithm;

architecture structural of LineAlgorithm is
component user is 
port( 
      enable : in std_logic ; 
      rst : in std_logic ;  
		Usersel : in std_logic ; --select which algorithm used
		selo : out std_logic ; 
		rsto : out std_logic 
      );
end component ; 
component controler is 
		port( 
		                   clk : in std_logic ;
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
end component ; 
component DDA is
port(     
                  clk : in std_logic ; 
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
end component ; 
component Bresenham is 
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
end component ; 
component MUX is 
port(     sel : in std_logic; 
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
end component ; 
component picture_output is 
port( clk : in std_logic ;
      rst : in std_logic ;
		rd : in std_logic ;
		wr : in std_logic ;
		x_in : in std_logic_vector(3 downto 0) ;
		Y_in : in std_logic_vector(3 downto 0) ;
		XY_out : out std_logic ;
		ready : out std_logic 
		);			 
end component ; 
component VGA is
    port (
        clk: in STD_LOGIC; 
        rstn: in STD_LOGIC;
		  databit : in std_logic;  
        pixel: out STD_LOGIC_VECTOR (7 downto 0); 
        blankn: out STD_LOGIC; 
        RDn: out STD_LOGIC; 
        WRn: out STD_LOGIC;      
        RAMDACD: inout STD_LOGIC_VECTOR (7 downto 0); 
        RS: inout STD_LOGIC_VECTOR (2 downto 0);
        hsync: out STD_LOGIC; 
        vsync: out STD_LOGIC; 
        triste: out STD_LOGIC; 
        rramce: out STD_LOGIC; 
        pixelclk: out STD_LOGIC   
            
     );
end component;
signal selAl : std_logic;
signal reset : std_logic;
signal dda_done_signal : std_logic;
signal bresenham_done_signal : std_logic;
signal acknowledge : std_logic;
signal enable_dda : std_logic;
signal enable_bresenham : std_logic;
signal pic_rd : std_logic;
signal dda_x : std_logic_vector(3 downto 0);
signal dda_y : std_logic_vector(3 downto 0);
signal bresenham_x : std_logic_vector(3 downto 0);
signal bresenham_y : std_logic_vector(3 downto 0);
signal first_x : std_logic_vector(3 downto 0); 
signal first_Y : std_logic_vector(3 downto 0);
signal pic_ready: std_logic; 
signal dda_write : std_logic; 
signal bresenham_write : std_logic; 
signal x_last : std_logic_vector(3 downto 0); 
signal y_last : std_logic_vector(3 downto 0);
signal pic_write : std_logic; 
signal pic_out : std_logic;
begin
bit_out <= pic_out;
u0 : User 
port map (start,reset_in,Algorithm_select,selAl);
u1 : controler 
port map (clk,reset,dda_done_signal,bresenham_done_signal,selAl,x,y,acknowledge,enable_dda,enable_bresenham,pic_rd,first_x,first_y);
u2 : DDA 
port map (clk,reset,enable_dda,first_x,first_y,pic_ready,acknowledge,dda_done_signal,dda_write,dda_x,dda_y);
u3 : Bresenham 
port map (clk,reset,enable_bresenham,first_x,first_y,pic_ready,acknowledge,bresenham_done_signal,Bresenham_write,bresenham_x,Bresenham_y);
u4 : Mux 
port map (selAl,dda_x,dda_y,bresenham_x,bresenham_y,dda_write,bresenham_write,x_last,y_last,pic_write);
u5 : picture_output
port map (clk,reset,pic_rd,pic_write,x_last,y_last,pic_out,pic_ready);
u6 : VGA
port map (clk,not(reset),pic_out,pixel,blankn,rdn,wrn,ramdacd,rs,hsync,vsync,triste,rramce,pixelclk);
end structural;

