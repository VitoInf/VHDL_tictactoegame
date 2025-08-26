library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

entity hw_image_generator is
  port(
    disp_ena :  in   std_logic;  --display enable ('1' = display time, '0' = blanking time)
    row      :  in   integer;    --row pixel coordinate
    column   :  in   integer;    --column pixel coordinate
	 player1	 :  in 	std_logic_vector(8 downto 0);
	 player2	 :  in 	std_logic_vector(8 downto 0);
	 x_cursore: in integer;
	 y_cursore: in integer;
	 tris1: in std_logic;
	 tris2: in std_logic;
	 draw: in std_logic;
	 red      :  out  std_logic_vector(3 downto 0) := (others => '0');  --red magnitude output to DAC
    green    :  out  std_logic_vector(3 downto 0) := (others => '0');  --green magnitude output to DAC
    blue     :  out  std_logic_vector(3 downto 0) := (others => '0')); --blue magnitude output to DAC
end hw_image_generator;

architecture behavior of hw_image_generator is

	begin
	
		disegna: process(disp_ena)
			begin
			
				if (disp_ena='1') then --display time
				
						if (tris1='0' AND tris2='0' AND draw='0') then
							--griglia
							if ((( (row>345 AND row<361) OR (row>661 AND row<677) ) AND (column>172 AND column<1105)) 		--righe orizzontali della griglia  
								OR (((column>473 AND column<489) OR (column>789 AND column<805) ) AND (row>44 AND row<978))) --righe verticali della griglia
							then
								red <= (OTHERS => '1');
								green <= (OTHERS => '1');
								blue <= (OTHERS => '1');
								
							--cursore
							elsif ( (((row >= x_cursore AND row <= x_cursore+4) OR (row >= x_cursore+262 AND row <= x_cursore+266))  AND  (column >= y_cursore AND column<=y_cursore+266))
									OR ( ((column>=y_cursore AND column<=y_cursore+4) OR (column>=y_cursore+262 AND column<=y_cursore+266)) AND (row>=x_cursore AND row<=x_cursore+266)) )  then
								red <= (OTHERS => '0');
								green <= (OTHERS => '1');
								blue <= (OTHERS => '0');
								
							--mosse in S1
							elsif (row>=84 AND row<=306 AND column>=212 AND column<=434) AND (player1(8)='1') AND (((row-84)=(column-212)) OR ((row-84)=(434-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=84 AND row<=306 AND column>=212 AND column<=434) AND player2(8)='1' then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
									
							--mosse in S2
							elsif (row>=84 AND row<=306 AND column>=528 AND column<=750) AND (player1(7)='1') AND (((row-84)=(column-528)) OR ((row-84)=(750-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=84 AND row<=306 AND column>=528 AND column<=750) AND player2(7)='1' then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
									
							--mosse in S3
							elsif (row>=84 AND row<=306 AND column>=844 AND column<=1065) AND (player1(6)='1') AND (((row-84)=(column-844)) OR ((row-84)=(1065-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=84 AND row<=306 AND column>=844 AND column<=1065) AND (player2(6)='1') then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
												
							--mosse in S4
							elsif (row>=400 AND row<=622 AND column>=212 AND column<=434) AND (player1(5)='1') AND (((row-400)=(column-212)) OR ((row-400)=(434-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=400 AND row<=622 AND column>=212 AND column<=434) AND (player2(5)='1') then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
									
							--mosse in S5
							elsif (row>=400 AND row<=622 AND column>=528 AND column<=750) AND (player1(4)='1') AND (((row-400)=(column-528)) OR ((row-400)=(750-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=400 AND row<=622 AND column>=528 AND column<=750) AND (player2(4)='1') then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
									
							--mosse in S6
							elsif (row>=400 AND row<=622 AND column>=844 AND column<=1065) AND (player1(3)='1') AND (((row-400)=(column-844)) OR ((row-400)=(1065-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=400 AND row<=622 AND column>=844 AND column<=1065) AND (player2(3)='1') then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
														
							--mosse in S7
							elsif (row>=716 AND row<=938 AND column>=212 AND column<=434) AND (player1(2)='1') AND (((row-716)=(column-212)) OR ((row-716)=(434-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=716 AND row<=938 AND column>=212 AND column<=434) AND (player2(2)='1') then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
									
							--mosse in S8
							elsif (row>=716 AND row<=938 AND column>=528 AND column<=750) AND (player1(1)='1') AND (((row-716)=(column-528)) OR ((row-716)=(750-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=716 AND row<=938 AND column>=528 AND column<=750) AND (player2(1)='1') then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
									
							--mosse in S9
							elsif (row>=716 AND row<=938 AND column>=844 AND column<=1065) AND (player1(0)='1') AND (((row-716)=(column-844)) OR ((row-716)=(1065-column))) then
										red <= (OTHERS => '1');
										green <= (OTHERS => '0');
										blue <= (OTHERS => '0');
							elsif (row>=716 AND row<=938 AND column>=844 AND column<=1065) AND player2(0)='1' then
									red <= (OTHERS => '0');
									green <= (OTHERS => '0');
									blue <= (OTHERS => '1');
													
							--sfondo nero
							else
								red <= (OTHERS => '0');
								green <= (OTHERS => '0');
								blue <= (OTHERS => '0');
							end if;
							
						--sfondo rosso se vince il giocatore 1
						elsif (tris1='1') then
								red <= (OTHERS => '1');
								green <= (OTHERS => '0');
								blue <= (OTHERS => '0');
								
						--sfondo blu se vince il giocatore 2
						elsif (tris2='1') then
								red <= (OTHERS => '0');
								green <= (OTHERS => '0');
								blue <= (OTHERS => '1');
								
						--sfondo verde in caso di pareggio
						elsif (draw='1') then
								red <= (OTHERS => '0');
								green <= (OTHERS => '1');
								blue <= (OTHERS => '0');
						end if;
						
				else --blanking time
						red <= (OTHERS => '0');
						green <= (OTHERS => '0');
						blue <= (OTHERS => '0');
						
				end if;
				
			end process;
end behavior;


