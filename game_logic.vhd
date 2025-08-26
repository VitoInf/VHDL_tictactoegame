library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

entity game_logic is
	port (
	clk_in: in std_logic;
	button_start: in std_logic;--bottone per iniziare a giocare
	button_play: in std_logic; --bottone per fare la propria mossa
	switch_reset: in std_logic; --switch per cominciare una nuova partita
	x_cursore: out integer;
	y_cursore: out integer;
	giocatore1: out std_logic_vector(8 downto 0);
	giocatore2: out std_logic_vector(8 downto 0);
	tris1: out std_logic;
	tris2: out std_logic;
	draw: out std_logic
	);
end game_logic;

architecture struct of game_logic is 
		
	component joystick is
		port(
			CLOCK : in  std_logic                     := '0'; --      clk.clk
			CH0   : out std_logic_vector(11 downto 0);        -- readings.CH0
			CH1   : out std_logic_vector(11 downto 0);        --         .CH1
			CH2   : out std_logic_vector(11 downto 0);        --         .CH2
			CH3   : out std_logic_vector(11 downto 0);        --         .CH3
			CH4   : out std_logic_vector(11 downto 0);        --         .CH4
			CH5   : out std_logic_vector(11 downto 0);        --         .CH5
			CH6   : out std_logic_vector(11 downto 0);        --         .CH6
			CH7   : out std_logic_vector(11 downto 0);        --         .CH7
			RESET : in  std_logic                     := '0'  --    reset.reset
		);
	end component;
	
	--segnali per il joystick
	signal x_reading, y_reading, ch2, ch3, ch4, ch5, ch6, ch7: std_logic_vector(11 downto 0);
	signal reset_joystick: std_logic:='0';	
	
	--definizione del tipo State e dei segnali current_state e next_state
	type State is (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9); 
	signal current_state: State := S0; 
   signal next_state: State;
	
	--segnali per la logica del gioco
   signal used : std_logic_vector(8 downto 0) := "000000000";
   signal player1 : std_logic_vector(8 downto 0) := "000000000";
	signal player2 : std_logic_vector(8 downto 0) := "000000000";
	signal current_player : std_logic := '0';
	signal movement: std_logic_vector(3 downto 0);
	
	--segnali per il check del tris
	signal check_tris1, check_tris2, check_draw: std_logic := '0';
	
	--segnali per le coordinate del cursore
	signal x_c, y_c: integer;
	
	--segnali per il clock divider
	signal clk: std_logic:='0';
	signal counter: std_logic_vector(18 downto 0):="0000000000000000000";
	 
	begin
    
		rtl: joystick port map(clk_in, x_reading, y_reading, ch2, ch3, ch4, ch5, ch6, ch7, reset_joystick);
		
		clockDivider: process(clk_in) 
			begin
				if rising_edge(clk_in) then
					counter<=counter + '1';
						if counter="1111010000100011111" then
							clk<=not clk;
							counter<="0000000000000000000";
						end if;
				end if;
			end process;
		
		movimento: process(clk)
			begin
				if rising_edge(clk) then
					if (button_start='0') then
						movement <= "1100";
					elsif (switch_reset='1') then
						movement <= "1111";
					elsif x_reading < "000100000000" then 
						movement <= "0001"; --sinistra
					elsif x_reading > "110000000000" then
						movement <= "0010"; --destra
					elsif y_reading < "0001000000000" then
						movement <= "0100"; --sopra
					elsif y_reading > "110000000000" then
						movement <= "1000"; --sotto
					else
						movement <= "0000"; --fermo
					end if;
				end if;
			end process;
			
			statereg: process(clk)
				begin
					if rising_edge(clk) then
							current_state <= next_state;
					end if;
				end process;
			
			fsm: process(movement)
				begin
					case current_state is
						when S0 =>
							case movement is
								when "1100" => next_state <= S1;
								when others => next_state <= S0;
							end case;
						when S1 =>
							case movement is
								when "0010" => next_state <= S2;
								when "1000" => next_state <= S4;
								when "1111" => next_state <= S0;
								when others => next_state <= S1;
							end case;
						when S2 =>
							case movement is
								when "0001" => next_state <= S1;
								when "0010" => next_state <= S3;
								when "1000" => next_state <= S5;
								when "1111" => next_state <= S0;
								when others => next_state <= S2;
							end case;
						when S3 =>
							case movement is 
								when "0001" => next_state <= S2;
								when "1000" => next_state <= S6;
								when "1111" => next_state <= S0;
								when others => next_state <= S3;
							end case;
						when S4 =>
							case movement is
								when "0010" => next_state <= S5;
								when "0100" => next_state <= S1;
								when "1000" => next_state <= S7;
								when "1111" => next_state <= S0;
								when others => next_state <= S4;
							end case;
						when S5 =>
							case movement is
								when "0001" => next_state <= S4;
								when "0010" => next_state <= S6;
								when "0100" => next_state <= S2;
								when "1000" => next_state <= S8;
								when "1111" => next_state <= S0;
								when others => next_state <= S5;
							end case;
						when S6 =>
							case movement is 
								when "0001" => next_state <= S5;
								when "0100" => next_state <= S3;
								when "1000" => next_state <= S9;
								when "1111" => next_state <= S0;
								when others => next_state <= S6;
							end case;
						when S7 =>
							case movement is
								when "0010" => next_state <= S8;
								when "0100" => next_state <= S4;
								when "1111" => next_state <= S0;
								when others => next_state <= S7;
							end case;
						when S8 =>
							case movement is
								when "0001" => next_state <= S7;
								when "0010" => next_state <= S9;
								when "0100" => next_state <= S5;
								when "1111" => next_state <= S0;
								when others => next_state <= S8;
							end case;
						when S9 =>
							case movement is 
								when "0001" => next_state <= S8;
								when "0100" => next_state <= S6;
								when "1111" => next_state <= S0;
								when others => next_state <= S9;
						end case;
					end case;
				end process;
				
				azione: process(clk)
					begin
						if rising_edge(clk) then
							if switch_reset='1' then
								used <= "000000000";
								player1 <= "000000000";
								player2 <= "000000000";
								current_player <= '0';
							end if;
							if button_play='0' then 
								case current_state is
									when S0 => 
										null; --non fare niente
									when S1 =>
										if used(8)='0' then
											used(8) <='1';
											if current_player='0' then
												player1(8) <= '1';
											else
												player2(8) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S2 =>
										if used(7)='0' then
											used(7) <='1';
											if current_player='0' then
												player1(7) <= '1';
											else
												player2(7) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S3 =>
										if used(6)='0' then
											used(6) <='1';
											if current_player='0' then
												player1(6) <= '1';
											else
												player2(6) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S4 =>
										if used(5)='0' then
											used(5) <='1';
											if current_player='0' then
												player1(5) <= '1';
											else
												player2(5) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S5 =>
										if used(4)='0' then
											used(4) <='1';
											if current_player='0' then
												player1(4) <= '1';
											else
												player2(4) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S6 =>
										if used(3)='0' then
											used(3) <='1';
											if current_player='0' then
												player1(3) <= '1';
											else
												player2(3) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S7 =>
										if used(2)='0' then
											used(2) <='1';
											if current_player='0' then
												player1(2) <= '1';
											else
												player2(2) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S8 =>
										if used(1)='0' then
											used(1) <='1';
											if current_player='0' then
												player1(1) <= '1';
											else
												player2(1) <= '1';
											end if;
											current_player <= not current_player;
										end if;
									when S9 =>
										if used(0)='0' then
											used(0) <='1';
											if current_player='0' then
												player1(0) <= '1';
											else
												player2(0) <= '1';
											end if;
											current_player <= not current_player;
										end if;
								end case;
							end if;
						end if;
					end process;
				
				check_tris: process(used, player1, player2)	
				begin
					 --check tris giocatore 1
					 if (player1(8) = '1' and player1(7) = '1' and player1(6) = '1') or
						 (player1(5) = '1' and player1(4) = '1' and player1(3) = '1') or
						 (player1(2) = '1' and player1(1) = '1' and player1(0) = '1') or
						 (player1(8) = '1' and player1(5) = '1' and player1(2) = '1') or
						 (player1(7) = '1' and player1(4) = '1' and player1(1) = '1') or
						 (player1(6) = '1' and player1(3) = '1' and player1(0) = '1') or
						 (player1(8) = '1' and player1(4) = '1' and player1(0) = '1') or
						 (player1(6) = '1' and player1(4) = '1' and player1(2) = '1') then
							check_tris1 <= '1';
							check_tris2 <= '0';
							check_draw <= '0';
					 --check tris giocatore 2
					 elsif (player2(8) = '1' and player2(7) = '1' and player2(6) = '1') or
							 (player2(5) = '1' and player2(4) = '1' and player2(3) = '1') or
							 (player2(2) = '1' and player2(1) = '1' and player2(0) = '1') or
							 (player2(8) = '1' and player2(5) = '1' and player2(2) = '1') or
							 (player2(7) = '1' and player2(4) = '1' and player2(1) = '1') or
							 (player2(6) = '1' and player2(3) = '1' and player2(0) = '1') or
							 (player2(8) = '1' and player2(4) = '1' and player2(0) = '1') or
							 (player2(6) = '1' and player2(4) = '1' and player2(2) = '1') then
								check_tris1 <= '0';
								check_tris2 <= '1';
								check_draw <= '0';
					--check pareggio
					elsif used="111111111" then
							check_tris1 <= '0';
							check_tris2 <= '0';
							check_draw <= '1';
					else
							check_tris1 <= '0';
							check_tris2 <= '0';
							check_draw <= '0';
					end if;
				end process;
						
			cursore: process(current_state)
				begin
						case current_state is
							when S0 => 
								x_c <= 1280;
								y_c <= 1024;
							when S1 => 
								x_c <= 62;
								y_c <= 190;
							when S2 => 
								x_c <= 62;
								y_c <= 506;
							when S3 => 
								x_c <= 62;
								y_c <= 822;
							when S4 => 
								x_c <= 378;
								y_c <= 190;
							when S5 => 
								x_c <= 378;
								y_c <= 506;
							when S6 => 
								x_c <= 378;
								y_c <= 822;
							when S7 => 
								x_c <= 694;
								y_c <= 190;
							when S8 => 
								x_c <= 694;
								y_c <= 506;
							when S9 => 
								x_c <= 694;
								y_c <= 822;
						end case;
				end process;
			
			
			giocatore1 <= player1;
			giocatore2 <= player2;
			
			x_cursore <= x_c;
			y_cursore <= y_c;
			
			tris1 <= check_tris1;
			tris2 <= check_tris2;
			draw <= check_draw;

end struct;