-- Copyright (C) 2021  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 21.1.0 Build 842 10/21/2021 SJ Lite Edition"

-- DATE "06/02/2026 20:38:13"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_ASDO_DATA1~	=>  Location: PIN_F4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_FLASH_nCE_nCSO~	=>  Location: PIN_E2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DCLK~	=>  Location: PIN_P3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DATA0~	=>  Location: PIN_N7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCEO~	=>  Location: PIN_P28,	 I/O Standard: 2.5 V,	 Current Strength: 8mA


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~padout\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~padout\ : std_logic;
SIGNAL \~ALTERA_DATA0~~padout\ : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_DATA0~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	alu_timing IS
    PORT (
	clk_i : IN std_logic;
	rst_i : IN std_logic;
	Y_i : IN std_logic_vector(7 DOWNTO 0);
	X_i : IN std_logic_vector(7 DOWNTO 0);
	ALUFN_i : IN std_logic_vector(4 DOWNTO 0);
	ALUout_o : BUFFER std_logic_vector(7 DOWNTO 0);
	Nflag_o : BUFFER std_logic;
	Cflag_o : BUFFER std_logic;
	Zflag_o : BUFFER std_logic;
	Vflag_o : BUFFER std_logic
	);
END alu_timing;

-- Design Ports Information
-- ALUout_o[0]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[1]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[2]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[3]	=>  Location: PIN_J17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[4]	=>  Location: PIN_H17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[5]	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[6]	=>  Location: PIN_J19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUout_o[7]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Nflag_o	=>  Location: PIN_G22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Cflag_o	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Zflag_o	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Vflag_o	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst_i	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk_i	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUFN_i[3]	=>  Location: PIN_G17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUFN_i[4]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUFN_i[0]	=>  Location: PIN_E24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUFN_i[1]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUFN_i[2]	=>  Location: PIN_J16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[0]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[0]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[1]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[3]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[2]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[2]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[1]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[7]	=>  Location: PIN_D20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[6]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[5]	=>  Location: PIN_E25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y_i[4]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[3]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[4]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[5]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[6]	=>  Location: PIN_G20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X_i[7]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF alu_timing IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk_i : std_logic;
SIGNAL ww_rst_i : std_logic;
SIGNAL ww_Y_i : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_X_i : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_ALUFN_i : std_logic_vector(4 DOWNTO 0);
SIGNAL ww_ALUout_o : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_Nflag_o : std_logic;
SIGNAL ww_Cflag_o : std_logic;
SIGNAL ww_Zflag_o : std_logic;
SIGNAL ww_Vflag_o : std_logic;
SIGNAL \clk_i~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALUout_o[0]~output_o\ : std_logic;
SIGNAL \ALUout_o[1]~output_o\ : std_logic;
SIGNAL \ALUout_o[2]~output_o\ : std_logic;
SIGNAL \ALUout_o[3]~output_o\ : std_logic;
SIGNAL \ALUout_o[4]~output_o\ : std_logic;
SIGNAL \ALUout_o[5]~output_o\ : std_logic;
SIGNAL \ALUout_o[6]~output_o\ : std_logic;
SIGNAL \ALUout_o[7]~output_o\ : std_logic;
SIGNAL \Nflag_o~output_o\ : std_logic;
SIGNAL \Cflag_o~output_o\ : std_logic;
SIGNAL \Zflag_o~output_o\ : std_logic;
SIGNAL \Vflag_o~output_o\ : std_logic;
SIGNAL \clk_i~input_o\ : std_logic;
SIGNAL \clk_i~inputclkctrl_outclk\ : std_logic;
SIGNAL \ALUFN_i[1]~input_o\ : std_logic;
SIGNAL \rst_i~input_o\ : std_logic;
SIGNAL \ALUFN_q~3_combout\ : std_logic;
SIGNAL \ALUFN_i[2]~input_o\ : std_logic;
SIGNAL \ALUFN_q~4_combout\ : std_logic;
SIGNAL \ALUFN_i[4]~input_o\ : std_logic;
SIGNAL \ALUFN_q~1_combout\ : std_logic;
SIGNAL \ALUFN_i[0]~input_o\ : std_logic;
SIGNAL \ALUFN_q~2_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~13_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~12_combout\ : std_logic;
SIGNAL \X_i[0]~input_o\ : std_logic;
SIGNAL \X_q~0_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~11_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~16_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~15_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~14_combout\ : std_logic;
SIGNAL \ALUFN_i[3]~input_o\ : std_logic;
SIGNAL \ALUFN_q~0_combout\ : std_logic;
SIGNAL \Y_i[0]~input_o\ : std_logic;
SIGNAL \Y_q~0_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~103_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[1]~49_combout\ : std_logic;
SIGNAL \Y_i[1]~input_o\ : std_logic;
SIGNAL \Y_q~1_combout\ : std_logic;
SIGNAL \u_alu|Equal4~1_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~2_combout\ : std_logic;
SIGNAL \X_i[2]~input_o\ : std_logic;
SIGNAL \X_q~1_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~45_combout\ : std_logic;
SIGNAL \Y_i[3]~input_o\ : std_logic;
SIGNAL \Y_q~2_combout\ : std_logic;
SIGNAL \Y_i[2]~input_o\ : std_logic;
SIGNAL \Y_q~3_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~3_combout\ : std_logic;
SIGNAL \Y_i[4]~input_o\ : std_logic;
SIGNAL \Y_q~7_combout\ : std_logic;
SIGNAL \Y_i[5]~input_o\ : std_logic;
SIGNAL \Y_q~6_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~6_combout\ : std_logic;
SIGNAL \Y_i[7]~input_o\ : std_logic;
SIGNAL \Y_q~4_combout\ : std_logic;
SIGNAL \Y_i[6]~input_o\ : std_logic;
SIGNAL \Y_q~5_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~5_combout\ : std_logic;
SIGNAL \X_i[1]~input_o\ : std_logic;
SIGNAL \X_q~2_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sr[2][4]~2_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[2][0]~4_combout\ : std_logic;
SIGNAL \u_alu|X_shifter[2]~0_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~46_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~99_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~47_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~48_combout\ : std_logic;
SIGNAL \ALUout_o~0_combout\ : std_logic;
SIGNAL \ALUout_o[0]~reg0_q\ : std_logic;
SIGNAL \u_alu|U_Shifter|sr[2][5]~3_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sr[2][5]~4_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~7_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[2][1]~22_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|res_inter[1]~0_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|res_inter[1]~1_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|res_inter[1]~2_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|res_inter[1]~3_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|carry[0]~0_combout\ : std_logic;
SIGNAL \u_alu|Equal4~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|Y_mux[0]~2_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|X_mux[0]~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|X_mux[0]~1_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|X_mux~2_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:1:FAi|s~combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~41_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[1]~51_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[1]~50_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[1]~100_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[1]~52_combout\ : std_logic;
SIGNAL \ALUout_o~1_combout\ : std_logic;
SIGNAL \ALUout_o[1]~reg0_q\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~116_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~117_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~114_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~115_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~104_combout\ : std_logic;
SIGNAL \u_alu|Equal9~0_combout\ : std_logic;
SIGNAL \u_alu|Y_adder[1]~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:2:FAi|s~combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~55_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~8_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sr[2][6]~6_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[2][2]~9_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[2][2]~10_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~53_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~54_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[2]~56_combout\ : std_logic;
SIGNAL \ALUout_o~2_combout\ : std_logic;
SIGNAL \ALUout_o[2]~reg0_q\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~11_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~12_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sr[2][7]~5_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~13_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[2][3]~14_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~57_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~58_combout\ : std_logic;
SIGNAL \X_i[3]~input_o\ : std_logic;
SIGNAL \X_q~3_combout\ : std_logic;
SIGNAL \u_alu|Y_adder[2]~1_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:3:FAi|s~combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~110_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~111_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~112_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~113_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~105_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~59_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[3]~60_combout\ : std_logic;
SIGNAL \ALUout_o~3_combout\ : std_logic;
SIGNAL \ALUout_o[3]~reg0_q\ : std_logic;
SIGNAL \u_alu|Equal4~2_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~16_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~101_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~67_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~68_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~15_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~66_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~69_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~43_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~42_combout\ : std_logic;
SIGNAL \X_i[4]~input_o\ : std_logic;
SIGNAL \X_q~4_combout\ : std_logic;
SIGNAL \u_alu|U_Logic|res_o~0_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~61_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~62_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~63_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~64_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~65_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[0]~44_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~108_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~109_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~70_combout\ : std_logic;
SIGNAL \u_alu|Y_adder[3]~2_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:4:FAi|s~combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[4]~71_combout\ : std_logic;
SIGNAL \ALUout_o~4_combout\ : std_logic;
SIGNAL \ALUout_o[4]~reg0_q\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~18_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~76_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~17_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~77_combout\ : std_logic;
SIGNAL \X_i[5]~input_o\ : std_logic;
SIGNAL \X_q~5_combout\ : std_logic;
SIGNAL \u_alu|U_Logic|res_o~1_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~72_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~73_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~74_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~75_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~106_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~107_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~78_combout\ : std_logic;
SIGNAL \u_alu|Y_adder[4]~3_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:5:FAi|s~combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[5]~79_combout\ : std_logic;
SIGNAL \ALUout_o~5_combout\ : std_logic;
SIGNAL \ALUout_o[5]~reg0_q\ : std_logic;
SIGNAL \X_i[6]~input_o\ : std_logic;
SIGNAL \X_q~6_combout\ : std_logic;
SIGNAL \u_alu|Y_adder[5]~4_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:5:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:6:FAi|s~combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[1]~83_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~84_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~85_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~86_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~87_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~88_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~81_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~80_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~82_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~89_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[6]~90_combout\ : std_logic;
SIGNAL \ALUout_o~6_combout\ : std_logic;
SIGNAL \ALUout_o[6]~reg0_q\ : std_logic;
SIGNAL \X_i[7]~input_o\ : std_logic;
SIGNAL \X_q~7_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~91_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~92_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~93_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~94_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~95_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~96_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~97_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~98_combout\ : std_logic;
SIGNAL \u_alu|Cflag_o~4_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|Y_mux[7]~3_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:6:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:6:FAi|cout~1_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|res_o[7]~0_combout\ : std_logic;
SIGNAL \ALUout_o~7_combout\ : std_logic;
SIGNAL \ALUout_o[7]~reg0feeder_combout\ : std_logic;
SIGNAL \ALUout_o[7]~reg0_q\ : std_logic;
SIGNAL \Nflag_o~reg0_q\ : std_logic;
SIGNAL \u_alu|Cflag_o~5_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Add0~0_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~20_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Add0~1_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Mux0~0_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~19_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Mux0~1_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Add1~0_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|sl[1][0]~21_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Mux1~0_combout\ : std_logic;
SIGNAL \u_alu|U_Shifter|Mux1~1_combout\ : std_logic;
SIGNAL \u_alu|Cflag_o~6_combout\ : std_logic;
SIGNAL \u_alu|Cflag_o~8_combout\ : std_logic;
SIGNAL \u_alu|Y_adder[7]~5_combout\ : std_logic;
SIGNAL \u_alu|U_AdderSub|fa_gen:7:FAi|cout~0_combout\ : std_logic;
SIGNAL \u_alu|Cflag_o~7_combout\ : std_logic;
SIGNAL \Cflag_o~reg0_q\ : std_logic;
SIGNAL \u_alu|Equal14~0_combout\ : std_logic;
SIGNAL \u_alu|Equal14~1_combout\ : std_logic;
SIGNAL \u_alu|ALUout_o[7]~102_combout\ : std_logic;
SIGNAL \u_alu|Equal14~2_combout\ : std_logic;
SIGNAL \u_alu|Equal14~3_combout\ : std_logic;
SIGNAL \Zflag_o~reg0_q\ : std_logic;
SIGNAL \u_alu|v_b_msb~0_combout\ : std_logic;
SIGNAL \u_alu|v_a_msb~0_combout\ : std_logic;
SIGNAL \u_alu|Vflag_o~0_combout\ : std_logic;
SIGNAL \Vflag_o~reg0_q\ : std_logic;
SIGNAL ALUFN_q : std_logic_vector(4 DOWNTO 0);
SIGNAL X_q : std_logic_vector(7 DOWNTO 0);
SIGNAL Y_q : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_alu|U_AdderSub|X_xor\ : std_logic_vector(7 DOWNTO 0);

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_clk_i <= clk_i;
ww_rst_i <= rst_i;
ww_Y_i <= Y_i;
ww_X_i <= X_i;
ww_ALUFN_i <= ALUFN_i;
ALUout_o <= ww_ALUout_o;
Nflag_o <= ww_Nflag_o;
Cflag_o <= ww_Cflag_o;
Zflag_o <= ww_Zflag_o;
Vflag_o <= ww_Vflag_o;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk_i~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk_i~input_o\);
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X69_Y73_N16
\ALUout_o[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[0]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[0]~output_o\);

-- Location: IOOBUF_X83_Y73_N16
\ALUout_o[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[1]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[1]~output_o\);

-- Location: IOOBUF_X65_Y73_N9
\ALUout_o[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[2]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[2]~output_o\);

-- Location: IOOBUF_X69_Y73_N2
\ALUout_o[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[3]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[3]~output_o\);

-- Location: IOOBUF_X67_Y73_N9
\ALUout_o[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[4]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[4]~output_o\);

-- Location: IOOBUF_X67_Y73_N2
\ALUout_o[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[5]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[5]~output_o\);

-- Location: IOOBUF_X72_Y73_N9
\ALUout_o[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[6]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[6]~output_o\);

-- Location: IOOBUF_X67_Y73_N16
\ALUout_o[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALUout_o[7]~reg0_q\,
	devoe => ww_devoe,
	o => \ALUout_o[7]~output_o\);

-- Location: IOOBUF_X72_Y73_N23
\Nflag_o~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Nflag_o~reg0_q\,
	devoe => ww_devoe,
	o => \Nflag_o~output_o\);

-- Location: IOOBUF_X87_Y73_N23
\Cflag_o~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Cflag_o~reg0_q\,
	devoe => ww_devoe,
	o => \Cflag_o~output_o\);

-- Location: IOOBUF_X69_Y73_N23
\Zflag_o~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Zflag_o~reg0_q\,
	devoe => ww_devoe,
	o => \Zflag_o~output_o\);

-- Location: IOOBUF_X72_Y73_N2
\Vflag_o~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Vflag_o~reg0_q\,
	devoe => ww_devoe,
	o => \Vflag_o~output_o\);

-- Location: IOIBUF_X0_Y36_N8
\clk_i~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk_i,
	o => \clk_i~input_o\);

-- Location: CLKCTRL_G2
\clk_i~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk_i~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk_i~inputclkctrl_outclk\);

-- Location: IOIBUF_X79_Y73_N8
\ALUFN_i[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ALUFN_i(1),
	o => \ALUFN_i[1]~input_o\);

-- Location: IOIBUF_X74_Y73_N22
\rst_i~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst_i,
	o => \rst_i~input_o\);

-- Location: LCCOMB_X79_Y72_N4
\ALUFN_q~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUFN_q~3_combout\ = (\ALUFN_i[1]~input_o\ & !\rst_i~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ALUFN_i[1]~input_o\,
	datad => \rst_i~input_o\,
	combout => \ALUFN_q~3_combout\);

-- Location: FF_X80_Y72_N31
\ALUFN_q[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \ALUFN_q~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ALUFN_q(1));

-- Location: IOIBUF_X65_Y73_N15
\ALUFN_i[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ALUFN_i(2),
	o => \ALUFN_i[2]~input_o\);

-- Location: LCCOMB_X73_Y71_N0
\ALUFN_q~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUFN_q~4_combout\ = (\ALUFN_i[2]~input_o\ & !\rst_i~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ALUFN_i[2]~input_o\,
	datad => \rst_i~input_o\,
	combout => \ALUFN_q~4_combout\);

-- Location: FF_X80_Y72_N1
\ALUFN_q[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \ALUFN_q~4_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ALUFN_q(2));

-- Location: IOIBUF_X81_Y73_N8
\ALUFN_i[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ALUFN_i(4),
	o => \ALUFN_i[4]~input_o\);

-- Location: LCCOMB_X81_Y72_N0
\ALUFN_q~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUFN_q~1_combout\ = (!\rst_i~input_o\ & \ALUFN_i[4]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datac => \ALUFN_i[4]~input_o\,
	combout => \ALUFN_q~1_combout\);

-- Location: FF_X80_Y72_N11
\ALUFN_q[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \ALUFN_q~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ALUFN_q(4));

-- Location: IOIBUF_X85_Y73_N22
\ALUFN_i[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ALUFN_i(0),
	o => \ALUFN_i[0]~input_o\);

-- Location: LCCOMB_X83_Y72_N4
\ALUFN_q~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUFN_q~2_combout\ = (!\rst_i~input_o\ & \ALUFN_i[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \ALUFN_i[0]~input_o\,
	combout => \ALUFN_q~2_combout\);

-- Location: FF_X80_Y72_N13
\ALUFN_q[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \ALUFN_q~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ALUFN_q(0));

-- Location: LCCOMB_X79_Y72_N26
\u_alu|ALUout_o[0]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~13_combout\ = (ALUFN_q(1) & (!ALUFN_q(2) & (ALUFN_q(4) $ (!ALUFN_q(0))))) # (!ALUFN_q(1) & (((ALUFN_q(4) & ALUFN_q(0))) # (!ALUFN_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000100010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => ALUFN_q(2),
	datac => ALUFN_q(4),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~13_combout\);

-- Location: LCCOMB_X79_Y72_N24
\u_alu|ALUout_o[0]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~12_combout\ = (ALUFN_q(4) & ((ALUFN_q(1) & (ALUFN_q(2) & !ALUFN_q(0))) # (!ALUFN_q(1) & ((ALUFN_q(2)) # (!ALUFN_q(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => ALUFN_q(2),
	datac => ALUFN_q(4),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~12_combout\);

-- Location: IOIBUF_X81_Y73_N22
\X_i[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(0),
	o => \X_i[0]~input_o\);

-- Location: LCCOMB_X81_Y72_N10
\X_q~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~0_combout\ = (!\rst_i~input_o\ & \X_i[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \X_i[0]~input_o\,
	combout => \X_q~0_combout\);

-- Location: FF_X80_Y72_N3
\X_q[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \X_q~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(0));

-- Location: LCCOMB_X79_Y72_N12
\u_alu|ALUout_o[0]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~11_combout\ = (X_q(0) & (\u_alu|ALUout_o[0]~13_combout\)) # (!X_q(0) & ((\u_alu|ALUout_o[0]~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~13_combout\,
	datab => \u_alu|ALUout_o[0]~12_combout\,
	datac => X_q(0),
	combout => \u_alu|ALUout_o[0]~11_combout\);

-- Location: LCCOMB_X79_Y72_N6
\u_alu|ALUout_o[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~16_combout\ = (ALUFN_q(2) & (!ALUFN_q(0) & (ALUFN_q(1) $ (!ALUFN_q(4))))) # (!ALUFN_q(2) & (ALUFN_q(1) $ (((ALUFN_q(4) & ALUFN_q(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => ALUFN_q(2),
	datac => ALUFN_q(4),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~16_combout\);

-- Location: LCCOMB_X79_Y69_N10
\u_alu|ALUout_o[0]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~15_combout\ = (ALUFN_q(0) & (((!ALUFN_q(1) & ALUFN_q(4))) # (!ALUFN_q(2)))) # (!ALUFN_q(0) & (((!ALUFN_q(1) & !ALUFN_q(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(2),
	datab => ALUFN_q(1),
	datac => ALUFN_q(4),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~15_combout\);

-- Location: LCCOMB_X79_Y72_N16
\u_alu|ALUout_o[0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~14_combout\ = (X_q(0) & (\u_alu|ALUout_o[0]~16_combout\)) # (!X_q(0) & ((\u_alu|ALUout_o[0]~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~16_combout\,
	datab => \u_alu|ALUout_o[0]~15_combout\,
	datac => X_q(0),
	combout => \u_alu|ALUout_o[0]~14_combout\);

-- Location: IOIBUF_X83_Y73_N22
\ALUFN_i[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ALUFN_i(3),
	o => \ALUFN_i[3]~input_o\);

-- Location: LCCOMB_X83_Y72_N2
\ALUFN_q~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUFN_q~0_combout\ = (!\rst_i~input_o\ & \ALUFN_i[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \ALUFN_i[3]~input_o\,
	combout => \ALUFN_q~0_combout\);

-- Location: FF_X80_Y72_N9
\ALUFN_q[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \ALUFN_q~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ALUFN_q(3));

-- Location: IOIBUF_X89_Y73_N15
\Y_i[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(0),
	o => \Y_i[0]~input_o\);

-- Location: LCCOMB_X80_Y72_N0
\Y_q~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~0_combout\ = (!\rst_i~input_o\ & \Y_i[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \Y_i[0]~input_o\,
	combout => \Y_q~0_combout\);

-- Location: FF_X80_Y72_N29
\Y_q[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \Y_q~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(0));

-- Location: LCCOMB_X79_Y72_N10
\u_alu|ALUout_o[0]~103\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~103_combout\ = (ALUFN_q(3) & ((Y_q(0) & ((\u_alu|ALUout_o[0]~14_combout\))) # (!Y_q(0) & (\u_alu|ALUout_o[0]~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~11_combout\,
	datab => \u_alu|ALUout_o[0]~14_combout\,
	datac => ALUFN_q(3),
	datad => Y_q(0),
	combout => \u_alu|ALUout_o[0]~103_combout\);

-- Location: LCCOMB_X79_Y70_N6
\u_alu|ALUout_o[1]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[1]~49_combout\ = (ALUFN_q(4) & (!ALUFN_q(3) & (!ALUFN_q(1) & !ALUFN_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => ALUFN_q(3),
	datac => ALUFN_q(1),
	datad => ALUFN_q(2),
	combout => \u_alu|ALUout_o[1]~49_combout\);

-- Location: IOIBUF_X87_Y73_N15
\Y_i[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(1),
	o => \Y_i[1]~input_o\);

-- Location: LCCOMB_X79_Y72_N2
\Y_q~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~1_combout\ = (!\rst_i~input_o\ & \Y_i[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \Y_i[1]~input_o\,
	combout => \Y_q~1_combout\);

-- Location: FF_X79_Y72_N3
\Y_q[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \Y_q~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(1));

-- Location: LCCOMB_X80_Y71_N16
\u_alu|Equal4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal4~1_combout\ = (!ALUFN_q(3) & ALUFN_q(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => ALUFN_q(3),
	datad => ALUFN_q(4),
	combout => \u_alu|Equal4~1_combout\);

-- Location: LCCOMB_X75_Y72_N10
\u_alu|U_Shifter|sl[1][0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~2_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(1))) # (!X_q(0) & ((Y_q(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(1),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(0),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~2_combout\);

-- Location: IOIBUF_X81_Y73_N1
\X_i[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(2),
	o => \X_i[2]~input_o\);

-- Location: LCCOMB_X80_Y70_N12
\X_q~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~1_combout\ = (\X_i[2]~input_o\ & !\rst_i~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \X_i[2]~input_o\,
	datad => \rst_i~input_o\,
	combout => \X_q~1_combout\);

-- Location: FF_X80_Y70_N13
\X_q[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \X_q~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(2));

-- Location: LCCOMB_X76_Y71_N24
\u_alu|ALUout_o[0]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~45_combout\ = (ALUFN_q(0) & (((ALUFN_q(3)) # (!X_q(2))) # (!ALUFN_q(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => ALUFN_q(3),
	datac => X_q(2),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~45_combout\);

-- Location: IOIBUF_X85_Y73_N1
\Y_i[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(3),
	o => \Y_i[3]~input_o\);

-- Location: LCCOMB_X80_Y70_N16
\Y_q~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~2_combout\ = (!\rst_i~input_o\ & \Y_i[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \Y_i[3]~input_o\,
	combout => \Y_q~2_combout\);

-- Location: FF_X80_Y70_N17
\Y_q[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \Y_q~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(3));

-- Location: IOIBUF_X79_Y73_N1
\Y_i[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(2),
	o => \Y_i[2]~input_o\);

-- Location: LCCOMB_X80_Y70_N26
\Y_q~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~3_combout\ = (!\rst_i~input_o\ & \Y_i[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \Y_i[2]~input_o\,
	combout => \Y_q~3_combout\);

-- Location: FF_X80_Y70_N27
\Y_q[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \Y_q~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(2));

-- Location: LCCOMB_X75_Y72_N20
\u_alu|U_Shifter|sl[1][0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~3_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(3))) # (!X_q(0) & ((Y_q(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(3),
	datab => Y_q(2),
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~3_combout\);

-- Location: IOIBUF_X72_Y73_N15
\Y_i[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(4),
	o => \Y_i[4]~input_o\);

-- Location: LCCOMB_X79_Y69_N8
\Y_q~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~7_combout\ = (!\rst_i~input_o\ & \Y_i[4]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_i~input_o\,
	datac => \Y_i[4]~input_o\,
	combout => \Y_q~7_combout\);

-- Location: FF_X79_Y69_N9
\Y_q[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \Y_q~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(4));

-- Location: IOIBUF_X83_Y73_N1
\Y_i[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(5),
	o => \Y_i[5]~input_o\);

-- Location: LCCOMB_X79_Y69_N16
\Y_q~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~6_combout\ = (!\rst_i~input_o\ & \Y_i[5]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst_i~input_o\,
	datad => \Y_i[5]~input_o\,
	combout => \Y_q~6_combout\);

-- Location: FF_X80_Y69_N9
\Y_q[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \Y_q~6_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(5));

-- Location: LCCOMB_X79_Y71_N26
\u_alu|U_Shifter|sl[1][0]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~6_combout\ = (X_q(0) & ((\u_alu|Equal4~1_combout\ & ((Y_q(5)))) # (!\u_alu|Equal4~1_combout\ & (Y_q(4))))) # (!X_q(0) & (Y_q(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(0),
	datab => Y_q(4),
	datac => \u_alu|Equal4~1_combout\,
	datad => Y_q(5),
	combout => \u_alu|U_Shifter|sl[1][0]~6_combout\);

-- Location: IOIBUF_X85_Y73_N15
\Y_i[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(7),
	o => \Y_i[7]~input_o\);

-- Location: LCCOMB_X80_Y70_N6
\Y_q~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~4_combout\ = (!\rst_i~input_o\ & \Y_i[7]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \Y_i[7]~input_o\,
	combout => \Y_q~4_combout\);

-- Location: FF_X80_Y70_N7
\Y_q[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \Y_q~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(7));

-- Location: IOIBUF_X67_Y73_N22
\Y_i[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Y_i(6),
	o => \Y_i[6]~input_o\);

-- Location: LCCOMB_X79_Y69_N14
\Y_q~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Y_q~5_combout\ = (!\rst_i~input_o\ & \Y_i[6]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_i~input_o\,
	datac => \Y_i[6]~input_o\,
	combout => \Y_q~5_combout\);

-- Location: FF_X79_Y69_N15
\Y_q[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \Y_q~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Y_q(6));

-- Location: LCCOMB_X79_Y71_N16
\u_alu|U_Shifter|sl[1][0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~5_combout\ = (X_q(0) & ((\u_alu|Equal4~1_combout\ & (Y_q(7))) # (!\u_alu|Equal4~1_combout\ & ((Y_q(6)))))) # (!X_q(0) & (((Y_q(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(0),
	datab => Y_q(7),
	datac => \u_alu|Equal4~1_combout\,
	datad => Y_q(6),
	combout => \u_alu|U_Shifter|sl[1][0]~5_combout\);

-- Location: IOIBUF_X85_Y73_N8
\X_i[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(1),
	o => \X_i[1]~input_o\);

-- Location: LCCOMB_X81_Y72_N20
\X_q~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~2_combout\ = (!\rst_i~input_o\ & \X_i[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \X_i[1]~input_o\,
	combout => \X_q~2_combout\);

-- Location: FF_X80_Y72_N27
\X_q[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \X_q~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(1));

-- Location: LCCOMB_X79_Y71_N20
\u_alu|U_Shifter|sr[2][4]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sr[2][4]~2_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(1) & ((\u_alu|U_Shifter|sl[1][0]~5_combout\))) # (!X_q(1) & (\u_alu|U_Shifter|sl[1][0]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~6_combout\,
	datab => \u_alu|U_Shifter|sl[1][0]~5_combout\,
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(1),
	combout => \u_alu|U_Shifter|sr[2][4]~2_combout\);

-- Location: LCCOMB_X76_Y71_N18
\u_alu|U_Shifter|sl[2][0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[2][0]~4_combout\ = (!X_q(1) & (!X_q(0) & (\u_alu|Equal4~1_combout\ & Y_q(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(1),
	datab => X_q(0),
	datac => \u_alu|Equal4~1_combout\,
	datad => Y_q(0),
	combout => \u_alu|U_Shifter|sl[2][0]~4_combout\);

-- Location: LCCOMB_X76_Y71_N20
\u_alu|X_shifter[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|X_shifter[2]~0_combout\ = ((ALUFN_q(3)) # (!X_q(2))) # (!ALUFN_q(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(4),
	datac => X_q(2),
	datad => ALUFN_q(3),
	combout => \u_alu|X_shifter[2]~0_combout\);

-- Location: LCCOMB_X76_Y71_N14
\u_alu|ALUout_o[0]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~46_combout\ = (ALUFN_q(0) & (((X_q(1) & \u_alu|Equal4~1_combout\)) # (!\u_alu|X_shifter[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(1),
	datab => \u_alu|X_shifter[2]~0_combout\,
	datac => \u_alu|Equal4~1_combout\,
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~46_combout\);

-- Location: LCCOMB_X76_Y71_N28
\u_alu|ALUout_o[0]~99\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~99_combout\ = ALUFN_q(0) $ (((ALUFN_q(4) & (!ALUFN_q(3) & X_q(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => ALUFN_q(3),
	datac => X_q(2),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~99_combout\);

-- Location: LCCOMB_X76_Y71_N0
\u_alu|ALUout_o[0]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~47_combout\ = (\u_alu|ALUout_o[0]~46_combout\ & ((\u_alu|U_Shifter|sr[2][4]~2_combout\) # ((\u_alu|ALUout_o[0]~99_combout\)))) # (!\u_alu|ALUout_o[0]~46_combout\ & (((\u_alu|U_Shifter|sl[2][0]~4_combout\ & 
-- !\u_alu|ALUout_o[0]~99_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sr[2][4]~2_combout\,
	datab => \u_alu|U_Shifter|sl[2][0]~4_combout\,
	datac => \u_alu|ALUout_o[0]~46_combout\,
	datad => \u_alu|ALUout_o[0]~99_combout\,
	combout => \u_alu|ALUout_o[0]~47_combout\);

-- Location: LCCOMB_X76_Y72_N2
\u_alu|ALUout_o[0]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~48_combout\ = (\u_alu|ALUout_o[0]~45_combout\ & ((\u_alu|ALUout_o[0]~47_combout\ & ((\u_alu|U_Shifter|sl[1][0]~3_combout\))) # (!\u_alu|ALUout_o[0]~47_combout\ & (\u_alu|U_Shifter|sl[1][0]~2_combout\)))) # 
-- (!\u_alu|ALUout_o[0]~45_combout\ & (((\u_alu|ALUout_o[0]~47_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~2_combout\,
	datab => \u_alu|ALUout_o[0]~45_combout\,
	datac => \u_alu|U_Shifter|sl[1][0]~3_combout\,
	datad => \u_alu|ALUout_o[0]~47_combout\,
	combout => \u_alu|ALUout_o[0]~48_combout\);

-- Location: LCCOMB_X76_Y72_N10
\ALUout_o~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~0_combout\ = (!\rst_i~input_o\ & ((\u_alu|ALUout_o[0]~103_combout\) # ((\u_alu|ALUout_o[1]~49_combout\ & \u_alu|ALUout_o[0]~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~103_combout\,
	datab => \rst_i~input_o\,
	datac => \u_alu|ALUout_o[1]~49_combout\,
	datad => \u_alu|ALUout_o[0]~48_combout\,
	combout => \ALUout_o~0_combout\);

-- Location: FF_X76_Y72_N11
\ALUout_o[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[0]~reg0_q\);

-- Location: LCCOMB_X79_Y71_N6
\u_alu|U_Shifter|sr[2][5]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sr[2][5]~3_combout\ = (X_q(1) & (((X_q(0))))) # (!X_q(1) & ((X_q(0) & ((Y_q(6)))) # (!X_q(0) & (Y_q(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => X_q(1),
	datac => X_q(0),
	datad => Y_q(6),
	combout => \u_alu|U_Shifter|sr[2][5]~3_combout\);

-- Location: LCCOMB_X79_Y71_N24
\u_alu|U_Shifter|sr[2][5]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sr[2][5]~4_combout\ = (\u_alu|Equal4~1_combout\ & ((\u_alu|U_Shifter|sr[2][5]~3_combout\ & ((!X_q(1)))) # (!\u_alu|U_Shifter|sr[2][5]~3_combout\ & (Y_q(7) & X_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sr[2][5]~3_combout\,
	datab => Y_q(7),
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(1),
	combout => \u_alu|U_Shifter|sr[2][5]~4_combout\);

-- Location: LCCOMB_X80_Y71_N20
\u_alu|U_Shifter|sl[1][0]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~7_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(0))) # (!X_q(0) & ((Y_q(1)))))) # (!\u_alu|Equal4~1_combout\ & (((Y_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(0),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(1),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~7_combout\);

-- Location: LCCOMB_X80_Y71_N4
\u_alu|U_Shifter|sl[2][1]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[2][1]~22_combout\ = (!X_q(1) & (\u_alu|U_Shifter|sl[1][0]~7_combout\ & (!ALUFN_q(3) & ALUFN_q(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(1),
	datab => \u_alu|U_Shifter|sl[1][0]~7_combout\,
	datac => ALUFN_q(3),
	datad => ALUFN_q(4),
	combout => \u_alu|U_Shifter|sl[2][1]~22_combout\);

-- Location: LCCOMB_X80_Y71_N30
\u_alu|U_Shifter|res_inter[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|res_inter[1]~0_combout\ = (X_q(1) & (((X_q(0))))) # (!X_q(1) & ((X_q(0) & ((Y_q(2)))) # (!X_q(0) & (Y_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(1),
	datab => Y_q(2),
	datac => X_q(1),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|res_inter[1]~0_combout\);

-- Location: LCCOMB_X80_Y71_N24
\u_alu|U_Shifter|res_inter[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|res_inter[1]~1_combout\ = (\u_alu|U_Shifter|res_inter[1]~0_combout\ & (((Y_q(4)) # (!X_q(1))))) # (!\u_alu|U_Shifter|res_inter[1]~0_combout\ & (Y_q(3) & (X_q(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|res_inter[1]~0_combout\,
	datab => Y_q(3),
	datac => X_q(1),
	datad => Y_q(4),
	combout => \u_alu|U_Shifter|res_inter[1]~1_combout\);

-- Location: LCCOMB_X77_Y71_N18
\u_alu|U_Shifter|res_inter[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|res_inter[1]~2_combout\ = (ALUFN_q(0) & (\u_alu|Equal4~1_combout\ & ((\u_alu|U_Shifter|res_inter[1]~1_combout\)))) # (!ALUFN_q(0) & (((\u_alu|U_Shifter|sl[2][1]~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => \u_alu|Equal4~1_combout\,
	datac => \u_alu|U_Shifter|sl[2][1]~22_combout\,
	datad => \u_alu|U_Shifter|res_inter[1]~1_combout\,
	combout => \u_alu|U_Shifter|res_inter[1]~2_combout\);

-- Location: LCCOMB_X76_Y71_N10
\u_alu|U_Shifter|res_inter[1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|res_inter[1]~3_combout\ = (\u_alu|X_shifter[2]~0_combout\ & (((\u_alu|U_Shifter|res_inter[1]~2_combout\)))) # (!\u_alu|X_shifter[2]~0_combout\ & (ALUFN_q(0) & (\u_alu|U_Shifter|sr[2][5]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|X_shifter[2]~0_combout\,
	datab => ALUFN_q(0),
	datac => \u_alu|U_Shifter|sr[2][5]~4_combout\,
	datad => \u_alu|U_Shifter|res_inter[1]~2_combout\,
	combout => \u_alu|U_Shifter|res_inter[1]~3_combout\);

-- Location: LCCOMB_X80_Y72_N30
\u_alu|U_AdderSub|carry[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|carry[0]~0_combout\ = (ALUFN_q(0) & (!ALUFN_q(1) & !ALUFN_q(2))) # (!ALUFN_q(0) & (ALUFN_q(1) $ (ALUFN_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datac => ALUFN_q(1),
	datad => ALUFN_q(2),
	combout => \u_alu|U_AdderSub|carry[0]~0_combout\);

-- Location: LCCOMB_X80_Y72_N6
\u_alu|Equal4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal4~0_combout\ = (ALUFN_q(3) & !ALUFN_q(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => ALUFN_q(3),
	datad => ALUFN_q(4),
	combout => \u_alu|Equal4~0_combout\);

-- Location: LCCOMB_X80_Y72_N24
\u_alu|U_AdderSub|Y_mux[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|Y_mux[0]~2_combout\ = (\u_alu|Equal4~0_combout\ & ((ALUFN_q(0)) # ((ALUFN_q(2)) # (!ALUFN_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => ALUFN_q(2),
	datac => \u_alu|Equal4~0_combout\,
	datad => ALUFN_q(1),
	combout => \u_alu|U_AdderSub|Y_mux[0]~2_combout\);

-- Location: LCCOMB_X80_Y72_N8
\u_alu|U_AdderSub|X_mux[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_mux[0]~0_combout\ = (ALUFN_q(0) & ((ALUFN_q(2)) # (!ALUFN_q(1)))) # (!ALUFN_q(0) & ((ALUFN_q(1)) # (!ALUFN_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => ALUFN_q(2),
	datad => ALUFN_q(1),
	combout => \u_alu|U_AdderSub|X_mux[0]~0_combout\);

-- Location: LCCOMB_X80_Y72_N2
\u_alu|U_AdderSub|X_mux[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_mux[0]~1_combout\ = (!ALUFN_q(4) & (ALUFN_q(3) & (X_q(0) & \u_alu|U_AdderSub|X_mux[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => ALUFN_q(3),
	datac => X_q(0),
	datad => \u_alu|U_AdderSub|X_mux[0]~0_combout\,
	combout => \u_alu|U_AdderSub|X_mux[0]~1_combout\);

-- Location: LCCOMB_X80_Y72_N28
\u_alu|U_AdderSub|fa_gen:0:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|X_mux[0]~1_combout\ & (((\u_alu|U_AdderSub|Y_mux[0]~2_combout\ & Y_q(0))))) # (!\u_alu|U_AdderSub|X_mux[0]~1_combout\ & (\u_alu|U_AdderSub|carry[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datab => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	datac => Y_q(0),
	datad => \u_alu|U_AdderSub|X_mux[0]~1_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\);

-- Location: LCCOMB_X80_Y72_N12
\u_alu|U_AdderSub|X_mux~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_mux~2_combout\ = (ALUFN_q(2) & (!ALUFN_q(0) & !ALUFN_q(1))) # (!ALUFN_q(2) & (ALUFN_q(0) & ALUFN_q(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(2),
	datac => ALUFN_q(0),
	datad => ALUFN_q(1),
	combout => \u_alu|U_AdderSub|X_mux~2_combout\);

-- Location: LCCOMB_X80_Y72_N26
\u_alu|U_AdderSub|X_xor[1]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(1) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((\u_alu|U_AdderSub|X_mux~2_combout\) # ((X_q(1) & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => X_q(1),
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(1));

-- Location: LCCOMB_X77_Y72_N12
\u_alu|U_AdderSub|fa_gen:1:FAi|s\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:1:FAi|s~combout\ = \u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\ $ (\u_alu|U_AdderSub|X_xor\(1) $ (((\u_alu|U_AdderSub|Y_mux[0]~2_combout\ & Y_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\,
	datab => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	datac => Y_q(1),
	datad => \u_alu|U_AdderSub|X_xor\(1),
	combout => \u_alu|U_AdderSub|fa_gen:1:FAi|s~combout\);

-- Location: LCCOMB_X79_Y72_N0
\u_alu|ALUout_o[6]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~41_combout\ = (!ALUFN_q(4) & (((!ALUFN_q(1) & !ALUFN_q(0))) # (!ALUFN_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => ALUFN_q(2),
	datac => ALUFN_q(4),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[6]~41_combout\);

-- Location: LCCOMB_X80_Y71_N2
\u_alu|ALUout_o[1]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[1]~51_combout\ = (Y_q(1) & (ALUFN_q(1) & (X_q(1)))) # (!Y_q(1) & ((ALUFN_q(2) & ((!X_q(1)))) # (!ALUFN_q(2) & (!ALUFN_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(1),
	datab => ALUFN_q(1),
	datac => X_q(1),
	datad => ALUFN_q(2),
	combout => \u_alu|ALUout_o[1]~51_combout\);

-- Location: LCCOMB_X79_Y72_N28
\u_alu|ALUout_o[1]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[1]~50_combout\ = (ALUFN_q(2) & (!ALUFN_q(1) & ((!X_q(1)) # (!Y_q(1))))) # (!ALUFN_q(2) & ((Y_q(1) & ((!X_q(1)) # (!ALUFN_q(1)))) # (!Y_q(1) & ((X_q(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011101011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => Y_q(1),
	datac => ALUFN_q(2),
	datad => X_q(1),
	combout => \u_alu|ALUout_o[1]~50_combout\);

-- Location: LCCOMB_X79_Y72_N22
\u_alu|ALUout_o[1]~100\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[1]~100_combout\ = (ALUFN_q(4) & ((ALUFN_q(0) & ((\u_alu|ALUout_o[1]~50_combout\))) # (!ALUFN_q(0) & (\u_alu|ALUout_o[1]~51_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~51_combout\,
	datab => \u_alu|ALUout_o[1]~50_combout\,
	datac => ALUFN_q(4),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[1]~100_combout\);

-- Location: LCCOMB_X76_Y72_N20
\u_alu|ALUout_o[1]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[1]~52_combout\ = (ALUFN_q(3) & ((\u_alu|ALUout_o[1]~100_combout\) # ((\u_alu|U_AdderSub|fa_gen:1:FAi|s~combout\ & \u_alu|ALUout_o[6]~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|fa_gen:1:FAi|s~combout\,
	datab => ALUFN_q(3),
	datac => \u_alu|ALUout_o[6]~41_combout\,
	datad => \u_alu|ALUout_o[1]~100_combout\,
	combout => \u_alu|ALUout_o[1]~52_combout\);

-- Location: LCCOMB_X76_Y72_N4
\ALUout_o~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~1_combout\ = (!\rst_i~input_o\ & ((\u_alu|ALUout_o[1]~52_combout\) # ((\u_alu|ALUout_o[1]~49_combout\ & \u_alu|U_Shifter|res_inter[1]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~49_combout\,
	datab => \rst_i~input_o\,
	datac => \u_alu|U_Shifter|res_inter[1]~3_combout\,
	datad => \u_alu|ALUout_o[1]~52_combout\,
	combout => \ALUout_o~1_combout\);

-- Location: FF_X76_Y72_N5
\ALUout_o[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[1]~reg0_q\);

-- Location: LCCOMB_X80_Y70_N30
\u_alu|ALUout_o[2]~116\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~116_combout\ = (Y_q(2) & (ALUFN_q(0) $ (((X_q(2) & ALUFN_q(1)))))) # (!Y_q(2) & ((ALUFN_q(0) & (X_q(2))) # (!ALUFN_q(0) & ((!ALUFN_q(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101010000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(2),
	datab => ALUFN_q(1),
	datac => Y_q(2),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[2]~116_combout\);

-- Location: LCCOMB_X80_Y70_N8
\u_alu|ALUout_o[2]~117\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~117_combout\ = (ALUFN_q(3) & (\u_alu|ALUout_o[2]~116_combout\)) # (!ALUFN_q(3) & (((!ALUFN_q(1) & !ALUFN_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[2]~116_combout\,
	datab => ALUFN_q(3),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[2]~117_combout\);

-- Location: LCCOMB_X77_Y71_N4
\u_alu|ALUout_o[2]~114\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~114_combout\ = (ALUFN_q(0) & (!ALUFN_q(1) & ((!X_q(2)) # (!Y_q(2))))) # (!ALUFN_q(0) & ((Y_q(2) & (ALUFN_q(1) & X_q(2))) # (!Y_q(2) & ((!X_q(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001000011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => Y_q(2),
	datac => ALUFN_q(1),
	datad => X_q(2),
	combout => \u_alu|ALUout_o[2]~114_combout\);

-- Location: LCCOMB_X77_Y71_N14
\u_alu|ALUout_o[2]~115\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~115_combout\ = (ALUFN_q(1) & (!ALUFN_q(0) & ((\u_alu|ALUout_o[2]~114_combout\) # (!ALUFN_q(3))))) # (!ALUFN_q(1) & (((\u_alu|ALUout_o[2]~114_combout\)) # (!ALUFN_q(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => ALUFN_q(3),
	datac => ALUFN_q(0),
	datad => \u_alu|ALUout_o[2]~114_combout\,
	combout => \u_alu|ALUout_o[2]~115_combout\);

-- Location: LCCOMB_X76_Y71_N30
\u_alu|ALUout_o[2]~104\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~104_combout\ = (ALUFN_q(4) & ((ALUFN_q(2) & ((\u_alu|ALUout_o[2]~115_combout\))) # (!ALUFN_q(2) & (\u_alu|ALUout_o[2]~117_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(2),
	datab => \u_alu|ALUout_o[2]~117_combout\,
	datac => \u_alu|ALUout_o[2]~115_combout\,
	datad => ALUFN_q(4),
	combout => \u_alu|ALUout_o[2]~104_combout\);

-- Location: LCCOMB_X77_Y72_N6
\u_alu|Equal9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal9~0_combout\ = (ALUFN_q(1) & (!ALUFN_q(2) & !ALUFN_q(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(1),
	datac => ALUFN_q(2),
	datad => ALUFN_q(0),
	combout => \u_alu|Equal9~0_combout\);

-- Location: LCCOMB_X80_Y72_N10
\u_alu|Y_adder[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Y_adder[1]~0_combout\ = (ALUFN_q(3) & (!ALUFN_q(4) & Y_q(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(3),
	datac => ALUFN_q(4),
	datad => Y_q(1),
	combout => \u_alu|Y_adder[1]~0_combout\);

-- Location: LCCOMB_X77_Y72_N0
\u_alu|U_AdderSub|fa_gen:1:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|X_xor\(1) & ((\u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\) # ((!\u_alu|Equal9~0_combout\ & \u_alu|Y_adder[1]~0_combout\)))) # (!\u_alu|U_AdderSub|X_xor\(1) & (!\u_alu|Equal9~0_combout\ 
-- & (\u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\ & \u_alu|Y_adder[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal9~0_combout\,
	datab => \u_alu|U_AdderSub|X_xor\(1),
	datac => \u_alu|U_AdderSub|fa_gen:0:FAi|cout~0_combout\,
	datad => \u_alu|Y_adder[1]~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\);

-- Location: LCCOMB_X80_Y72_N20
\u_alu|U_AdderSub|X_xor[2]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(2) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((X_q(2) & (!\u_alu|U_AdderSub|X_mux~2_combout\ & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(2),
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(2));

-- Location: LCCOMB_X75_Y72_N24
\u_alu|U_AdderSub|fa_gen:2:FAi|s\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:2:FAi|s~combout\ = \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\ $ (\u_alu|U_AdderSub|X_xor\(2) $ (((\u_alu|U_AdderSub|Y_mux[0]~2_combout\ & Y_q(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	datab => \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\,
	datac => Y_q(2),
	datad => \u_alu|U_AdderSub|X_xor\(2),
	combout => \u_alu|U_AdderSub|fa_gen:2:FAi|s~combout\);

-- Location: LCCOMB_X75_Y72_N26
\u_alu|ALUout_o[2]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~55_combout\ = (\u_alu|ALUout_o[2]~104_combout\) # ((\u_alu|ALUout_o[6]~41_combout\ & \u_alu|U_AdderSub|fa_gen:2:FAi|s~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[2]~104_combout\,
	datab => \u_alu|ALUout_o[6]~41_combout\,
	datad => \u_alu|U_AdderSub|fa_gen:2:FAi|s~combout\,
	combout => \u_alu|ALUout_o[2]~55_combout\);

-- Location: LCCOMB_X76_Y71_N4
\u_alu|U_Shifter|sl[1][0]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~8_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(5))) # (!X_q(0) & ((Y_q(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => Y_q(4),
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~8_combout\);

-- Location: LCCOMB_X79_Y71_N14
\u_alu|U_Shifter|sr[2][6]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sr[2][6]~6_combout\ = (ALUFN_q(4) & (!X_q(1) & (!ALUFN_q(3) & \u_alu|U_Shifter|sl[1][0]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => X_q(1),
	datac => ALUFN_q(3),
	datad => \u_alu|U_Shifter|sl[1][0]~5_combout\,
	combout => \u_alu|U_Shifter|sr[2][6]~6_combout\);

-- Location: LCCOMB_X80_Y71_N26
\u_alu|U_Shifter|sl[2][2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[2][2]~9_combout\ = (X_q(1) & (((X_q(0))))) # (!X_q(1) & ((X_q(0) & (Y_q(1))) # (!X_q(0) & ((Y_q(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(1),
	datab => Y_q(2),
	datac => X_q(1),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[2][2]~9_combout\);

-- Location: LCCOMB_X80_Y71_N28
\u_alu|U_Shifter|sl[2][2]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[2][2]~10_combout\ = (\u_alu|Equal4~1_combout\ & ((\u_alu|U_Shifter|sl[2][2]~9_combout\ & (!X_q(1))) # (!\u_alu|U_Shifter|sl[2][2]~9_combout\ & (X_q(1) & Y_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[2][2]~9_combout\,
	datab => \u_alu|Equal4~1_combout\,
	datac => X_q(1),
	datad => Y_q(0),
	combout => \u_alu|U_Shifter|sl[2][2]~10_combout\);

-- Location: LCCOMB_X79_Y71_N2
\u_alu|ALUout_o[2]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~53_combout\ = (\u_alu|ALUout_o[0]~99_combout\ & (((\u_alu|ALUout_o[0]~46_combout\)))) # (!\u_alu|ALUout_o[0]~99_combout\ & ((\u_alu|ALUout_o[0]~46_combout\ & (\u_alu|U_Shifter|sr[2][6]~6_combout\)) # (!\u_alu|ALUout_o[0]~46_combout\ & 
-- ((\u_alu|U_Shifter|sl[2][2]~10_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~99_combout\,
	datab => \u_alu|U_Shifter|sr[2][6]~6_combout\,
	datac => \u_alu|ALUout_o[0]~46_combout\,
	datad => \u_alu|U_Shifter|sl[2][2]~10_combout\,
	combout => \u_alu|ALUout_o[2]~53_combout\);

-- Location: LCCOMB_X75_Y72_N6
\u_alu|ALUout_o[2]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~54_combout\ = (\u_alu|ALUout_o[0]~45_combout\ & ((\u_alu|ALUout_o[2]~53_combout\ & (\u_alu|U_Shifter|sl[1][0]~8_combout\)) # (!\u_alu|ALUout_o[2]~53_combout\ & ((\u_alu|U_Shifter|sl[1][0]~3_combout\))))) # 
-- (!\u_alu|ALUout_o[0]~45_combout\ & (((\u_alu|ALUout_o[2]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~8_combout\,
	datab => \u_alu|U_Shifter|sl[1][0]~3_combout\,
	datac => \u_alu|ALUout_o[0]~45_combout\,
	datad => \u_alu|ALUout_o[2]~53_combout\,
	combout => \u_alu|ALUout_o[2]~54_combout\);

-- Location: LCCOMB_X75_Y72_N12
\u_alu|ALUout_o[2]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[2]~56_combout\ = (ALUFN_q(3) & ((\u_alu|ALUout_o[2]~55_combout\) # ((\u_alu|ALUout_o[1]~49_combout\ & \u_alu|ALUout_o[2]~54_combout\)))) # (!ALUFN_q(3) & (\u_alu|ALUout_o[1]~49_combout\ & ((\u_alu|ALUout_o[2]~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(3),
	datab => \u_alu|ALUout_o[1]~49_combout\,
	datac => \u_alu|ALUout_o[2]~55_combout\,
	datad => \u_alu|ALUout_o[2]~54_combout\,
	combout => \u_alu|ALUout_o[2]~56_combout\);

-- Location: LCCOMB_X75_Y72_N16
\ALUout_o~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~2_combout\ = (!\rst_i~input_o\ & \u_alu|ALUout_o[2]~56_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \u_alu|ALUout_o[2]~56_combout\,
	combout => \ALUout_o~2_combout\);

-- Location: FF_X75_Y72_N17
\ALUout_o[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[2]~reg0_q\);

-- Location: LCCOMB_X77_Y71_N12
\u_alu|U_Shifter|sl[1][0]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~11_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(4))) # (!X_q(0) & ((Y_q(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(3),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~11_combout\);

-- Location: LCCOMB_X77_Y71_N30
\u_alu|U_Shifter|sl[1][0]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~12_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & ((Y_q(6)))) # (!X_q(0) & (Y_q(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(6),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~12_combout\);

-- Location: LCCOMB_X79_Y71_N12
\u_alu|U_Shifter|sr[2][7]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sr[2][7]~5_combout\ = (!X_q(0) & (Y_q(7) & (\u_alu|Equal4~1_combout\ & !X_q(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(0),
	datab => Y_q(7),
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(1),
	combout => \u_alu|U_Shifter|sr[2][7]~5_combout\);

-- Location: LCCOMB_X80_Y71_N22
\u_alu|U_Shifter|sl[1][0]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~13_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & ((Y_q(2)))) # (!X_q(0) & (Y_q(3))))) # (!\u_alu|Equal4~1_combout\ & (Y_q(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(3),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(2),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~13_combout\);

-- Location: LCCOMB_X80_Y71_N8
\u_alu|U_Shifter|sl[2][3]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[2][3]~14_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(1) & ((\u_alu|U_Shifter|sl[1][0]~7_combout\))) # (!X_q(1) & (\u_alu|U_Shifter|sl[1][0]~13_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~13_combout\,
	datab => \u_alu|U_Shifter|sl[1][0]~7_combout\,
	datac => X_q(1),
	datad => \u_alu|Equal4~1_combout\,
	combout => \u_alu|U_Shifter|sl[2][3]~14_combout\);

-- Location: LCCOMB_X77_Y71_N24
\u_alu|ALUout_o[3]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~57_combout\ = (\u_alu|ALUout_o[0]~99_combout\ & (\u_alu|ALUout_o[0]~46_combout\)) # (!\u_alu|ALUout_o[0]~99_combout\ & ((\u_alu|ALUout_o[0]~46_combout\ & (\u_alu|U_Shifter|sr[2][7]~5_combout\)) # (!\u_alu|ALUout_o[0]~46_combout\ & 
-- ((\u_alu|U_Shifter|sl[2][3]~14_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~99_combout\,
	datab => \u_alu|ALUout_o[0]~46_combout\,
	datac => \u_alu|U_Shifter|sr[2][7]~5_combout\,
	datad => \u_alu|U_Shifter|sl[2][3]~14_combout\,
	combout => \u_alu|ALUout_o[3]~57_combout\);

-- Location: LCCOMB_X77_Y71_N26
\u_alu|ALUout_o[3]~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~58_combout\ = (\u_alu|ALUout_o[0]~45_combout\ & ((\u_alu|ALUout_o[3]~57_combout\ & ((\u_alu|U_Shifter|sl[1][0]~12_combout\))) # (!\u_alu|ALUout_o[3]~57_combout\ & (\u_alu|U_Shifter|sl[1][0]~11_combout\)))) # 
-- (!\u_alu|ALUout_o[0]~45_combout\ & (((\u_alu|ALUout_o[3]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~11_combout\,
	datab => \u_alu|ALUout_o[0]~45_combout\,
	datac => \u_alu|U_Shifter|sl[1][0]~12_combout\,
	datad => \u_alu|ALUout_o[3]~57_combout\,
	combout => \u_alu|ALUout_o[3]~58_combout\);

-- Location: IOIBUF_X87_Y73_N8
\X_i[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(3),
	o => \X_i[3]~input_o\);

-- Location: LCCOMB_X80_Y70_N0
\X_q~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~3_combout\ = (!\rst_i~input_o\ & \X_i[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \X_i[3]~input_o\,
	combout => \X_q~3_combout\);

-- Location: FF_X80_Y70_N1
\X_q[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \X_q~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(3));

-- Location: LCCOMB_X80_Y72_N22
\u_alu|U_AdderSub|X_xor[3]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(3) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((X_q(3) & (!\u_alu|U_AdderSub|X_mux~2_combout\ & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(3),
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(3));

-- Location: LCCOMB_X77_Y72_N2
\u_alu|Y_adder[2]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Y_adder[2]~1_combout\ = (!ALUFN_q(4) & (Y_q(2) & ALUFN_q(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(4),
	datac => Y_q(2),
	datad => ALUFN_q(3),
	combout => \u_alu|Y_adder[2]~1_combout\);

-- Location: LCCOMB_X77_Y72_N4
\u_alu|U_AdderSub|fa_gen:2:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|X_xor\(2) & ((\u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\) # ((!\u_alu|Equal9~0_combout\ & \u_alu|Y_adder[2]~1_combout\)))) # (!\u_alu|U_AdderSub|X_xor\(2) & (!\u_alu|Equal9~0_combout\ 
-- & (\u_alu|Y_adder[2]~1_combout\ & \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal9~0_combout\,
	datab => \u_alu|Y_adder[2]~1_combout\,
	datac => \u_alu|U_AdderSub|X_xor\(2),
	datad => \u_alu|U_AdderSub|fa_gen:1:FAi|cout~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\);

-- Location: LCCOMB_X77_Y71_N28
\u_alu|U_AdderSub|fa_gen:3:FAi|s\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:3:FAi|s~combout\ = \u_alu|U_AdderSub|X_xor\(3) $ (\u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\ $ (((\u_alu|U_AdderSub|Y_mux[0]~2_combout\ & Y_q(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	datab => \u_alu|U_AdderSub|X_xor\(3),
	datac => Y_q(3),
	datad => \u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:3:FAi|s~combout\);

-- Location: LCCOMB_X80_Y70_N14
\u_alu|ALUout_o[3]~110\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~110_combout\ = (ALUFN_q(0) & (!ALUFN_q(1) & ((!Y_q(3)) # (!X_q(3))))) # (!ALUFN_q(0) & ((X_q(3) & (ALUFN_q(1) & Y_q(3))) # (!X_q(3) & ((!Y_q(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001000011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => X_q(3),
	datac => ALUFN_q(1),
	datad => Y_q(3),
	combout => \u_alu|ALUout_o[3]~110_combout\);

-- Location: LCCOMB_X80_Y70_N24
\u_alu|ALUout_o[3]~111\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~111_combout\ = (\u_alu|ALUout_o[3]~110_combout\ & (((!ALUFN_q(0)) # (!ALUFN_q(1))))) # (!\u_alu|ALUout_o[3]~110_combout\ & (!ALUFN_q(3) & ((!ALUFN_q(0)) # (!ALUFN_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[3]~110_combout\,
	datab => ALUFN_q(3),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[3]~111_combout\);

-- Location: LCCOMB_X80_Y70_N10
\u_alu|ALUout_o[3]~112\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~112_combout\ = (Y_q(3) & (ALUFN_q(0) $ (((X_q(3) & ALUFN_q(1)))))) # (!Y_q(3) & ((ALUFN_q(0) & (X_q(3))) # (!ALUFN_q(0) & ((!ALUFN_q(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101010001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => X_q(3),
	datac => ALUFN_q(1),
	datad => Y_q(3),
	combout => \u_alu|ALUout_o[3]~112_combout\);

-- Location: LCCOMB_X80_Y70_N4
\u_alu|ALUout_o[3]~113\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~113_combout\ = (ALUFN_q(3) & (\u_alu|ALUout_o[3]~112_combout\)) # (!ALUFN_q(3) & (((!ALUFN_q(1) & !ALUFN_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[3]~112_combout\,
	datab => ALUFN_q(3),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[3]~113_combout\);

-- Location: LCCOMB_X80_Y70_N28
\u_alu|ALUout_o[3]~105\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~105_combout\ = (ALUFN_q(4) & ((ALUFN_q(2) & (\u_alu|ALUout_o[3]~111_combout\)) # (!ALUFN_q(2) & ((\u_alu|ALUout_o[3]~113_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => \u_alu|ALUout_o[3]~111_combout\,
	datac => \u_alu|ALUout_o[3]~113_combout\,
	datad => ALUFN_q(2),
	combout => \u_alu|ALUout_o[3]~105_combout\);

-- Location: LCCOMB_X77_Y71_N6
\u_alu|ALUout_o[3]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~59_combout\ = (\u_alu|ALUout_o[3]~105_combout\) # ((\u_alu|U_AdderSub|fa_gen:3:FAi|s~combout\ & \u_alu|ALUout_o[6]~41_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_alu|U_AdderSub|fa_gen:3:FAi|s~combout\,
	datac => \u_alu|ALUout_o[6]~41_combout\,
	datad => \u_alu|ALUout_o[3]~105_combout\,
	combout => \u_alu|ALUout_o[3]~59_combout\);

-- Location: LCCOMB_X77_Y71_N0
\u_alu|ALUout_o[3]~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[3]~60_combout\ = (\u_alu|ALUout_o[3]~58_combout\ & ((\u_alu|ALUout_o[1]~49_combout\) # ((ALUFN_q(3) & \u_alu|ALUout_o[3]~59_combout\)))) # (!\u_alu|ALUout_o[3]~58_combout\ & (((ALUFN_q(3) & \u_alu|ALUout_o[3]~59_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[3]~58_combout\,
	datab => \u_alu|ALUout_o[1]~49_combout\,
	datac => ALUFN_q(3),
	datad => \u_alu|ALUout_o[3]~59_combout\,
	combout => \u_alu|ALUout_o[3]~60_combout\);

-- Location: LCCOMB_X77_Y71_N16
\ALUout_o~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~3_combout\ = (!\rst_i~input_o\ & \u_alu|ALUout_o[3]~60_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \u_alu|ALUout_o[3]~60_combout\,
	combout => \ALUout_o~3_combout\);

-- Location: FF_X77_Y71_N17
\ALUout_o[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[3]~reg0_q\);

-- Location: LCCOMB_X80_Y71_N18
\u_alu|Equal4~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal4~2_combout\ = (ALUFN_q(4) & ALUFN_q(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(4),
	datac => ALUFN_q(3),
	combout => \u_alu|Equal4~2_combout\);

-- Location: LCCOMB_X77_Y71_N20
\u_alu|U_Shifter|sl[1][0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~16_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & ((Y_q(3)))) # (!X_q(0) & (Y_q(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => X_q(0),
	datac => Y_q(3),
	datad => \u_alu|Equal4~1_combout\,
	combout => \u_alu|U_Shifter|sl[1][0]~16_combout\);

-- Location: LCCOMB_X77_Y71_N2
\u_alu|ALUout_o[4]~101\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~101_combout\ = ALUFN_q(0) $ ((((ALUFN_q(3)) # (!ALUFN_q(4))) # (!X_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(2),
	datab => ALUFN_q(3),
	datac => ALUFN_q(0),
	datad => ALUFN_q(4),
	combout => \u_alu|ALUout_o[4]~101_combout\);

-- Location: LCCOMB_X76_Y71_N6
\u_alu|ALUout_o[4]~67\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~67_combout\ = (ALUFN_q(0)) # ((X_q(1) & (\u_alu|X_shifter[2]~0_combout\ & \u_alu|Equal4~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(1),
	datab => \u_alu|X_shifter[2]~0_combout\,
	datac => \u_alu|Equal4~1_combout\,
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[4]~67_combout\);

-- Location: LCCOMB_X76_Y71_N16
\u_alu|ALUout_o[4]~68\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~68_combout\ = (\u_alu|ALUout_o[4]~101_combout\ & (((!\u_alu|ALUout_o[4]~67_combout\)))) # (!\u_alu|ALUout_o[4]~101_combout\ & ((\u_alu|ALUout_o[4]~67_combout\ & ((\u_alu|U_Shifter|sr[2][4]~2_combout\))) # 
-- (!\u_alu|ALUout_o[4]~67_combout\ & (\u_alu|U_Shifter|sl[2][0]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[4]~101_combout\,
	datab => \u_alu|U_Shifter|sl[2][0]~4_combout\,
	datac => \u_alu|U_Shifter|sr[2][4]~2_combout\,
	datad => \u_alu|ALUout_o[4]~67_combout\,
	combout => \u_alu|ALUout_o[4]~68_combout\);

-- Location: LCCOMB_X77_Y71_N10
\u_alu|U_Shifter|sl[1][0]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~15_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(1))) # (!X_q(0) & ((Y_q(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(1),
	datab => X_q(0),
	datac => Y_q(2),
	datad => \u_alu|Equal4~1_combout\,
	combout => \u_alu|U_Shifter|sl[1][0]~15_combout\);

-- Location: LCCOMB_X77_Y71_N22
\u_alu|ALUout_o[4]~66\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~66_combout\ = (!ALUFN_q(0) & (((ALUFN_q(3)) # (!ALUFN_q(4))) # (!X_q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(2),
	datab => ALUFN_q(3),
	datac => ALUFN_q(0),
	datad => ALUFN_q(4),
	combout => \u_alu|ALUout_o[4]~66_combout\);

-- Location: LCCOMB_X76_Y71_N26
\u_alu|ALUout_o[4]~69\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~69_combout\ = (\u_alu|ALUout_o[4]~68_combout\ & ((\u_alu|U_Shifter|sl[1][0]~16_combout\) # ((!\u_alu|ALUout_o[4]~66_combout\)))) # (!\u_alu|ALUout_o[4]~68_combout\ & (((\u_alu|U_Shifter|sl[1][0]~15_combout\ & 
-- \u_alu|ALUout_o[4]~66_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~16_combout\,
	datab => \u_alu|ALUout_o[4]~68_combout\,
	datac => \u_alu|U_Shifter|sl[1][0]~15_combout\,
	datad => \u_alu|ALUout_o[4]~66_combout\,
	combout => \u_alu|ALUout_o[4]~69_combout\);

-- Location: LCCOMB_X79_Y69_N2
\u_alu|ALUout_o[0]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~43_combout\ = (ALUFN_q(0) & ((ALUFN_q(2)) # (ALUFN_q(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(2),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~43_combout\);

-- Location: LCCOMB_X79_Y69_N24
\u_alu|ALUout_o[0]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~42_combout\ = ((!ALUFN_q(2) & ALUFN_q(1))) # (!ALUFN_q(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(2),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~42_combout\);

-- Location: IOIBUF_X81_Y73_N15
\X_i[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(4),
	o => \X_i[4]~input_o\);

-- Location: LCCOMB_X80_Y69_N18
\X_q~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~4_combout\ = (\X_i[4]~input_o\ & !\rst_i~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \X_i[4]~input_o\,
	datac => \rst_i~input_o\,
	combout => \X_q~4_combout\);

-- Location: FF_X80_Y69_N19
\X_q[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \X_q~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(4));

-- Location: LCCOMB_X79_Y69_N18
\u_alu|U_Logic|res_o~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Logic|res_o~0_combout\ = (ALUFN_q(4) & (ALUFN_q(3) & (Y_q(4) $ (X_q(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => X_q(4),
	datac => ALUFN_q(4),
	datad => ALUFN_q(3),
	combout => \u_alu|U_Logic|res_o~0_combout\);

-- Location: LCCOMB_X80_Y69_N4
\u_alu|ALUout_o[4]~61\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~61_combout\ = (ALUFN_q(3) & ((Y_q(4)) # ((ALUFN_q(2) & X_q(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => ALUFN_q(2),
	datac => X_q(4),
	datad => ALUFN_q(3),
	combout => \u_alu|ALUout_o[4]~61_combout\);

-- Location: LCCOMB_X80_Y69_N30
\u_alu|ALUout_o[4]~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~62_combout\ = (ALUFN_q(1) & (((ALUFN_q(2))))) # (!ALUFN_q(1) & (((!\u_alu|ALUout_o[4]~61_combout\)) # (!ALUFN_q(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => ALUFN_q(2),
	datac => \u_alu|ALUout_o[4]~61_combout\,
	datad => ALUFN_q(1),
	combout => \u_alu|ALUout_o[4]~62_combout\);

-- Location: LCCOMB_X80_Y69_N0
\u_alu|ALUout_o[4]~63\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~63_combout\ = (ALUFN_q(3) & (ALUFN_q(4) & ALUFN_q(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(3),
	datac => ALUFN_q(4),
	datad => ALUFN_q(1),
	combout => \u_alu|ALUout_o[4]~63_combout\);

-- Location: LCCOMB_X80_Y69_N2
\u_alu|ALUout_o[4]~64\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~64_combout\ = (\u_alu|ALUout_o[4]~63_combout\ & ((Y_q(4) & (X_q(4))) # (!Y_q(4) & (!X_q(4) & \u_alu|ALUout_o[4]~62_combout\)))) # (!\u_alu|ALUout_o[4]~63_combout\ & (((\u_alu|ALUout_o[4]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => X_q(4),
	datac => \u_alu|ALUout_o[4]~62_combout\,
	datad => \u_alu|ALUout_o[4]~63_combout\,
	combout => \u_alu|ALUout_o[4]~64_combout\);

-- Location: LCCOMB_X80_Y69_N12
\u_alu|ALUout_o[4]~65\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~65_combout\ = (\u_alu|ALUout_o[0]~43_combout\ & (\u_alu|ALUout_o[0]~42_combout\ & (\u_alu|U_Logic|res_o~0_combout\))) # (!\u_alu|ALUout_o[0]~43_combout\ & (((\u_alu|ALUout_o[4]~64_combout\)) # (!\u_alu|ALUout_o[0]~42_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~43_combout\,
	datab => \u_alu|ALUout_o[0]~42_combout\,
	datac => \u_alu|U_Logic|res_o~0_combout\,
	datad => \u_alu|ALUout_o[4]~64_combout\,
	combout => \u_alu|ALUout_o[4]~65_combout\);

-- Location: LCCOMB_X79_Y69_N28
\u_alu|ALUout_o[0]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[0]~44_combout\ = (ALUFN_q(1)) # (!ALUFN_q(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[0]~44_combout\);

-- Location: LCCOMB_X80_Y69_N20
\u_alu|ALUout_o[4]~108\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~108_combout\ = (ALUFN_q(3) & ((Y_q(4) & ((\u_alu|ALUout_o[4]~65_combout\) # (!X_q(4)))) # (!Y_q(4) & ((X_q(4)) # (!\u_alu|ALUout_o[4]~65_combout\))))) # (!ALUFN_q(3) & (((!\u_alu|ALUout_o[4]~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => X_q(4),
	datac => ALUFN_q(3),
	datad => \u_alu|ALUout_o[4]~65_combout\,
	combout => \u_alu|ALUout_o[4]~108_combout\);

-- Location: LCCOMB_X80_Y69_N22
\u_alu|ALUout_o[4]~109\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~109_combout\ = (\u_alu|ALUout_o[0]~44_combout\ & (\u_alu|ALUout_o[4]~65_combout\)) # (!\u_alu|ALUout_o[0]~44_combout\ & ((ALUFN_q(4) & ((\u_alu|ALUout_o[4]~108_combout\))) # (!ALUFN_q(4) & (!\u_alu|ALUout_o[4]~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[4]~65_combout\,
	datab => \u_alu|ALUout_o[0]~44_combout\,
	datac => ALUFN_q(4),
	datad => \u_alu|ALUout_o[4]~108_combout\,
	combout => \u_alu|ALUout_o[4]~109_combout\);

-- Location: LCCOMB_X76_Y72_N22
\u_alu|ALUout_o[4]~70\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~70_combout\ = (\u_alu|ALUout_o[1]~49_combout\ & ((\u_alu|ALUout_o[4]~69_combout\) # ((\u_alu|Equal4~2_combout\ & \u_alu|ALUout_o[4]~109_combout\)))) # (!\u_alu|ALUout_o[1]~49_combout\ & (\u_alu|Equal4~2_combout\ & 
-- ((\u_alu|ALUout_o[4]~109_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~49_combout\,
	datab => \u_alu|Equal4~2_combout\,
	datac => \u_alu|ALUout_o[4]~69_combout\,
	datad => \u_alu|ALUout_o[4]~109_combout\,
	combout => \u_alu|ALUout_o[4]~70_combout\);

-- Location: LCCOMB_X80_Y72_N16
\u_alu|U_AdderSub|X_xor[4]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(4) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((X_q(4) & (!\u_alu|U_AdderSub|X_mux~2_combout\ & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(4),
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(4));

-- Location: LCCOMB_X79_Y72_N30
\u_alu|Y_adder[3]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Y_adder[3]~2_combout\ = (!ALUFN_q(4) & (ALUFN_q(3) & Y_q(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(4),
	datac => ALUFN_q(3),
	datad => Y_q(3),
	combout => \u_alu|Y_adder[3]~2_combout\);

-- Location: LCCOMB_X77_Y72_N22
\u_alu|U_AdderSub|fa_gen:3:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|X_xor\(3) & ((\u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\) # ((\u_alu|Y_adder[3]~2_combout\ & !\u_alu|Equal9~0_combout\)))) # (!\u_alu|U_AdderSub|X_xor\(3) & 
-- (\u_alu|Y_adder[3]~2_combout\ & (\u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\ & !\u_alu|Equal9~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Y_adder[3]~2_combout\,
	datab => \u_alu|U_AdderSub|X_xor\(3),
	datac => \u_alu|U_AdderSub|fa_gen:2:FAi|cout~0_combout\,
	datad => \u_alu|Equal9~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\);

-- Location: LCCOMB_X76_Y72_N0
\u_alu|U_AdderSub|fa_gen:4:FAi|s\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:4:FAi|s~combout\ = \u_alu|U_AdderSub|X_xor\(4) $ (\u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\ $ (((Y_q(4) & \u_alu|U_AdderSub|Y_mux[0]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datab => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	datac => \u_alu|U_AdderSub|X_xor\(4),
	datad => \u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:4:FAi|s~combout\);

-- Location: LCCOMB_X76_Y72_N18
\u_alu|ALUout_o[4]~71\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[4]~71_combout\ = (\u_alu|ALUout_o[4]~70_combout\) # ((ALUFN_q(3) & (\u_alu|ALUout_o[6]~41_combout\ & \u_alu|U_AdderSub|fa_gen:4:FAi|s~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[4]~70_combout\,
	datab => ALUFN_q(3),
	datac => \u_alu|ALUout_o[6]~41_combout\,
	datad => \u_alu|U_AdderSub|fa_gen:4:FAi|s~combout\,
	combout => \u_alu|ALUout_o[4]~71_combout\);

-- Location: LCCOMB_X76_Y72_N14
\ALUout_o~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~4_combout\ = (!\rst_i~input_o\ & \u_alu|ALUout_o[4]~71_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \u_alu|ALUout_o[4]~71_combout\,
	combout => \ALUout_o~4_combout\);

-- Location: FF_X76_Y72_N15
\ALUout_o[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[4]~reg0_q\);

-- Location: LCCOMB_X76_Y71_N12
\u_alu|U_Shifter|sl[1][0]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~18_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & ((Y_q(4)))) # (!X_q(0) & (Y_q(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => Y_q(4),
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~18_combout\);

-- Location: LCCOMB_X76_Y71_N22
\u_alu|ALUout_o[5]~76\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~76_combout\ = (\u_alu|ALUout_o[4]~67_combout\ & (\u_alu|U_Shifter|sr[2][5]~4_combout\ & ((!\u_alu|ALUout_o[4]~101_combout\)))) # (!\u_alu|ALUout_o[4]~67_combout\ & (((\u_alu|U_Shifter|sl[2][1]~22_combout\) # 
-- (\u_alu|ALUout_o[4]~101_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[4]~67_combout\,
	datab => \u_alu|U_Shifter|sr[2][5]~4_combout\,
	datac => \u_alu|U_Shifter|sl[2][1]~22_combout\,
	datad => \u_alu|ALUout_o[4]~101_combout\,
	combout => \u_alu|ALUout_o[5]~76_combout\);

-- Location: LCCOMB_X80_Y71_N12
\u_alu|U_Shifter|sl[1][0]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~17_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & ((Y_q(2)))) # (!X_q(0) & (Y_q(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(3),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(2),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~17_combout\);

-- Location: LCCOMB_X76_Y71_N8
\u_alu|ALUout_o[5]~77\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~77_combout\ = (\u_alu|ALUout_o[4]~66_combout\ & ((\u_alu|ALUout_o[5]~76_combout\ & (\u_alu|U_Shifter|sl[1][0]~18_combout\)) # (!\u_alu|ALUout_o[5]~76_combout\ & ((\u_alu|U_Shifter|sl[1][0]~17_combout\))))) # 
-- (!\u_alu|ALUout_o[4]~66_combout\ & (((\u_alu|ALUout_o[5]~76_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~18_combout\,
	datab => \u_alu|ALUout_o[4]~66_combout\,
	datac => \u_alu|ALUout_o[5]~76_combout\,
	datad => \u_alu|U_Shifter|sl[1][0]~17_combout\,
	combout => \u_alu|ALUout_o[5]~77_combout\);

-- Location: IOIBUF_X83_Y73_N8
\X_i[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(5),
	o => \X_i[5]~input_o\);

-- Location: LCCOMB_X80_Y69_N8
\X_q~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~5_combout\ = (!\rst_i~input_o\ & \X_i[5]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_i~input_o\,
	datab => \X_i[5]~input_o\,
	combout => \X_q~5_combout\);

-- Location: FF_X80_Y69_N15
\X_q[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	asdata => \X_q~5_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(5));

-- Location: LCCOMB_X80_Y69_N14
\u_alu|U_Logic|res_o~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Logic|res_o~1_combout\ = (ALUFN_q(3) & (ALUFN_q(4) & (X_q(5) $ (Y_q(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(3),
	datab => ALUFN_q(4),
	datac => X_q(5),
	datad => Y_q(5),
	combout => \u_alu|U_Logic|res_o~1_combout\);

-- Location: LCCOMB_X80_Y69_N16
\u_alu|ALUout_o[5]~72\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~72_combout\ = (ALUFN_q(3) & ((Y_q(5)) # ((X_q(5) & ALUFN_q(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => X_q(5),
	datac => ALUFN_q(2),
	datad => ALUFN_q(3),
	combout => \u_alu|ALUout_o[5]~72_combout\);

-- Location: LCCOMB_X80_Y69_N26
\u_alu|ALUout_o[5]~73\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~73_combout\ = (ALUFN_q(1) & (((ALUFN_q(2))))) # (!ALUFN_q(1) & (((!\u_alu|ALUout_o[5]~72_combout\)) # (!ALUFN_q(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => \u_alu|ALUout_o[5]~72_combout\,
	datac => ALUFN_q(2),
	datad => ALUFN_q(1),
	combout => \u_alu|ALUout_o[5]~73_combout\);

-- Location: LCCOMB_X80_Y69_N28
\u_alu|ALUout_o[5]~74\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~74_combout\ = (\u_alu|ALUout_o[4]~63_combout\ & ((Y_q(5) & ((X_q(5)))) # (!Y_q(5) & (\u_alu|ALUout_o[5]~73_combout\ & !X_q(5))))) # (!\u_alu|ALUout_o[4]~63_combout\ & (((\u_alu|ALUout_o[5]~73_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => \u_alu|ALUout_o[4]~63_combout\,
	datac => \u_alu|ALUout_o[5]~73_combout\,
	datad => X_q(5),
	combout => \u_alu|ALUout_o[5]~74_combout\);

-- Location: LCCOMB_X80_Y69_N6
\u_alu|ALUout_o[5]~75\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~75_combout\ = (\u_alu|ALUout_o[0]~43_combout\ & (\u_alu|ALUout_o[0]~42_combout\ & (\u_alu|U_Logic|res_o~1_combout\))) # (!\u_alu|ALUout_o[0]~43_combout\ & (((\u_alu|ALUout_o[5]~74_combout\)) # (!\u_alu|ALUout_o[0]~42_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~43_combout\,
	datab => \u_alu|ALUout_o[0]~42_combout\,
	datac => \u_alu|U_Logic|res_o~1_combout\,
	datad => \u_alu|ALUout_o[5]~74_combout\,
	combout => \u_alu|ALUout_o[5]~75_combout\);

-- Location: LCCOMB_X80_Y69_N24
\u_alu|ALUout_o[5]~106\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~106_combout\ = (ALUFN_q(3) & ((X_q(5) & ((\u_alu|ALUout_o[5]~75_combout\) # (!Y_q(5)))) # (!X_q(5) & ((Y_q(5)) # (!\u_alu|ALUout_o[5]~75_combout\))))) # (!ALUFN_q(3) & (((!\u_alu|ALUout_o[5]~75_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(5),
	datab => Y_q(5),
	datac => ALUFN_q(3),
	datad => \u_alu|ALUout_o[5]~75_combout\,
	combout => \u_alu|ALUout_o[5]~106_combout\);

-- Location: LCCOMB_X80_Y69_N10
\u_alu|ALUout_o[5]~107\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~107_combout\ = (\u_alu|ALUout_o[0]~44_combout\ & (\u_alu|ALUout_o[5]~75_combout\)) # (!\u_alu|ALUout_o[0]~44_combout\ & ((ALUFN_q(4) & ((\u_alu|ALUout_o[5]~106_combout\))) # (!ALUFN_q(4) & (!\u_alu|ALUout_o[5]~75_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[5]~75_combout\,
	datab => \u_alu|ALUout_o[0]~44_combout\,
	datac => ALUFN_q(4),
	datad => \u_alu|ALUout_o[5]~106_combout\,
	combout => \u_alu|ALUout_o[5]~107_combout\);

-- Location: LCCOMB_X76_Y72_N28
\u_alu|ALUout_o[5]~78\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~78_combout\ = (\u_alu|ALUout_o[1]~49_combout\ & ((\u_alu|ALUout_o[5]~77_combout\) # ((\u_alu|Equal4~2_combout\ & \u_alu|ALUout_o[5]~107_combout\)))) # (!\u_alu|ALUout_o[1]~49_combout\ & (\u_alu|Equal4~2_combout\ & 
-- ((\u_alu|ALUout_o[5]~107_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~49_combout\,
	datab => \u_alu|Equal4~2_combout\,
	datac => \u_alu|ALUout_o[5]~77_combout\,
	datad => \u_alu|ALUout_o[5]~107_combout\,
	combout => \u_alu|ALUout_o[5]~78_combout\);

-- Location: LCCOMB_X79_Y69_N20
\u_alu|Y_adder[4]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Y_adder[4]~3_combout\ = (Y_q(4) & (!ALUFN_q(4) & ALUFN_q(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(4),
	datac => ALUFN_q(4),
	datad => ALUFN_q(3),
	combout => \u_alu|Y_adder[4]~3_combout\);

-- Location: LCCOMB_X77_Y72_N8
\u_alu|U_AdderSub|fa_gen:4:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\ & ((\u_alu|U_AdderSub|X_xor\(4)) # ((!\u_alu|Equal9~0_combout\ & \u_alu|Y_adder[4]~3_combout\)))) # (!\u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\ & 
-- (!\u_alu|Equal9~0_combout\ & (\u_alu|Y_adder[4]~3_combout\ & \u_alu|U_AdderSub|X_xor\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal9~0_combout\,
	datab => \u_alu|Y_adder[4]~3_combout\,
	datac => \u_alu|U_AdderSub|fa_gen:3:FAi|cout~0_combout\,
	datad => \u_alu|U_AdderSub|X_xor\(4),
	combout => \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\);

-- Location: LCCOMB_X80_Y72_N18
\u_alu|U_AdderSub|X_xor[5]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(5) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((X_q(5) & (!\u_alu|U_AdderSub|X_mux~2_combout\ & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(5),
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(5));

-- Location: LCCOMB_X77_Y72_N18
\u_alu|U_AdderSub|fa_gen:5:FAi|s\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:5:FAi|s~combout\ = \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\ $ (\u_alu|U_AdderSub|X_xor\(5) $ (((Y_q(5) & \u_alu|U_AdderSub|Y_mux[0]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\,
	datac => \u_alu|U_AdderSub|X_xor\(5),
	datad => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:5:FAi|s~combout\);

-- Location: LCCOMB_X76_Y72_N6
\u_alu|ALUout_o[5]~79\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[5]~79_combout\ = (\u_alu|ALUout_o[5]~78_combout\) # ((ALUFN_q(3) & (\u_alu|ALUout_o[6]~41_combout\ & \u_alu|U_AdderSub|fa_gen:5:FAi|s~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(3),
	datab => \u_alu|ALUout_o[5]~78_combout\,
	datac => \u_alu|ALUout_o[6]~41_combout\,
	datad => \u_alu|U_AdderSub|fa_gen:5:FAi|s~combout\,
	combout => \u_alu|ALUout_o[5]~79_combout\);

-- Location: LCCOMB_X76_Y72_N16
\ALUout_o~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~5_combout\ = (!\rst_i~input_o\ & \u_alu|ALUout_o[5]~79_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \u_alu|ALUout_o[5]~79_combout\,
	combout => \ALUout_o~5_combout\);

-- Location: FF_X76_Y72_N17
\ALUout_o[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[5]~reg0_q\);

-- Location: IOIBUF_X74_Y73_N15
\X_i[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(6),
	o => \X_i[6]~input_o\);

-- Location: LCCOMB_X79_Y69_N30
\X_q~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~6_combout\ = (!\rst_i~input_o\ & \X_i[6]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_i~input_o\,
	datac => \X_i[6]~input_o\,
	combout => \X_q~6_combout\);

-- Location: FF_X79_Y69_N31
\X_q[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \X_q~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(6));

-- Location: LCCOMB_X80_Y72_N4
\u_alu|U_AdderSub|X_xor[6]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(6) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((X_q(6) & (!\u_alu|U_AdderSub|X_mux~2_combout\ & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(6),
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(6));

-- Location: LCCOMB_X79_Y69_N22
\u_alu|Y_adder[5]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Y_adder[5]~4_combout\ = (Y_q(5) & (!ALUFN_q(4) & ALUFN_q(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => Y_q(5),
	datac => ALUFN_q(4),
	datad => ALUFN_q(3),
	combout => \u_alu|Y_adder[5]~4_combout\);

-- Location: LCCOMB_X77_Y72_N28
\u_alu|U_AdderSub|fa_gen:5:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:5:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\ & ((\u_alu|U_AdderSub|X_xor\(5)) # ((!\u_alu|Equal9~0_combout\ & \u_alu|Y_adder[5]~4_combout\)))) # (!\u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\ & 
-- (!\u_alu|Equal9~0_combout\ & (\u_alu|U_AdderSub|X_xor\(5) & \u_alu|Y_adder[5]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal9~0_combout\,
	datab => \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\,
	datac => \u_alu|U_AdderSub|X_xor\(5),
	datad => \u_alu|Y_adder[5]~4_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:5:FAi|cout~0_combout\);

-- Location: LCCOMB_X77_Y72_N30
\u_alu|U_AdderSub|fa_gen:6:FAi|s\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:6:FAi|s~combout\ = \u_alu|U_AdderSub|X_xor\(6) $ (\u_alu|U_AdderSub|fa_gen:5:FAi|cout~0_combout\ $ (((\u_alu|U_AdderSub|Y_mux[0]~2_combout\ & Y_q(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|X_xor\(6),
	datab => \u_alu|U_AdderSub|Y_mux[0]~2_combout\,
	datac => Y_q(6),
	datad => \u_alu|U_AdderSub|fa_gen:5:FAi|cout~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:6:FAi|s~combout\);

-- Location: LCCOMB_X79_Y72_N8
\u_alu|ALUout_o[1]~83\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[1]~83_combout\ = (!ALUFN_q(1) & (!ALUFN_q(3) & !ALUFN_q(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(1),
	datab => ALUFN_q(3),
	datac => ALUFN_q(2),
	combout => \u_alu|ALUout_o[1]~83_combout\);

-- Location: LCCOMB_X80_Y71_N14
\u_alu|ALUout_o[6]~84\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~84_combout\ = (X_q(1) & ((\u_alu|Equal4~1_combout\ & ((Y_q(3)))) # (!\u_alu|Equal4~1_combout\ & (Y_q(5))))) # (!X_q(1) & (Y_q(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => Y_q(3),
	datac => X_q(1),
	datad => \u_alu|Equal4~1_combout\,
	combout => \u_alu|ALUout_o[6]~84_combout\);

-- Location: LCCOMB_X80_Y71_N0
\u_alu|ALUout_o[6]~85\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~85_combout\ = (X_q(1) & ((\u_alu|Equal4~1_combout\ & ((Y_q(4)))) # (!\u_alu|Equal4~1_combout\ & (Y_q(6))))) # (!X_q(1) & (Y_q(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(6),
	datab => Y_q(4),
	datac => X_q(1),
	datad => \u_alu|Equal4~1_combout\,
	combout => \u_alu|ALUout_o[6]~85_combout\);

-- Location: LCCOMB_X80_Y71_N10
\u_alu|ALUout_o[6]~86\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~86_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (\u_alu|ALUout_o[6]~84_combout\)) # (!X_q(0) & ((\u_alu|ALUout_o[6]~85_combout\))))) # (!\u_alu|Equal4~1_combout\ & (((\u_alu|ALUout_o[6]~85_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal4~1_combout\,
	datab => X_q(0),
	datac => \u_alu|ALUout_o[6]~84_combout\,
	datad => \u_alu|ALUout_o[6]~85_combout\,
	combout => \u_alu|ALUout_o[6]~86_combout\);

-- Location: LCCOMB_X79_Y71_N22
\u_alu|ALUout_o[6]~87\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~87_combout\ = (ALUFN_q(0) & (((\u_alu|U_Shifter|sr[2][6]~6_combout\)))) # (!ALUFN_q(0) & (\u_alu|Equal4~1_combout\ & ((\u_alu|ALUout_o[6]~86_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal4~1_combout\,
	datab => \u_alu|U_Shifter|sr[2][6]~6_combout\,
	datac => \u_alu|ALUout_o[6]~86_combout\,
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[6]~87_combout\);

-- Location: LCCOMB_X79_Y71_N0
\u_alu|ALUout_o[6]~88\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~88_combout\ = (\u_alu|X_shifter[2]~0_combout\ & (\u_alu|ALUout_o[6]~87_combout\)) # (!\u_alu|X_shifter[2]~0_combout\ & (((!ALUFN_q(0) & \u_alu|U_Shifter|sl[2][2]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[6]~87_combout\,
	datab => ALUFN_q(0),
	datac => \u_alu|X_shifter[2]~0_combout\,
	datad => \u_alu|U_Shifter|sl[2][2]~10_combout\,
	combout => \u_alu|ALUout_o[6]~88_combout\);

-- Location: LCCOMB_X79_Y69_N26
\u_alu|ALUout_o[6]~81\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~81_combout\ = (Y_q(6) & (((ALUFN_q(1) & X_q(6))))) # (!Y_q(6) & ((ALUFN_q(2) & ((!X_q(6)))) # (!ALUFN_q(2) & (!ALUFN_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(2),
	datab => Y_q(6),
	datac => ALUFN_q(1),
	datad => X_q(6),
	combout => \u_alu|ALUout_o[6]~81_combout\);

-- Location: LCCOMB_X79_Y69_N0
\u_alu|ALUout_o[6]~80\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~80_combout\ = (ALUFN_q(2) & (!ALUFN_q(1) & ((!X_q(6)) # (!Y_q(6))))) # (!ALUFN_q(2) & ((Y_q(6) & ((!X_q(6)) # (!ALUFN_q(1)))) # (!Y_q(6) & ((X_q(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011101001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(2),
	datab => Y_q(6),
	datac => ALUFN_q(1),
	datad => X_q(6),
	combout => \u_alu|ALUout_o[6]~80_combout\);

-- Location: LCCOMB_X79_Y69_N12
\u_alu|ALUout_o[6]~82\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~82_combout\ = (ALUFN_q(3) & ((ALUFN_q(0) & ((\u_alu|ALUout_o[6]~80_combout\))) # (!ALUFN_q(0) & (\u_alu|ALUout_o[6]~81_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => ALUFN_q(3),
	datac => \u_alu|ALUout_o[6]~81_combout\,
	datad => \u_alu|ALUout_o[6]~80_combout\,
	combout => \u_alu|ALUout_o[6]~82_combout\);

-- Location: LCCOMB_X79_Y72_N18
\u_alu|ALUout_o[6]~89\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~89_combout\ = (ALUFN_q(4) & ((\u_alu|ALUout_o[6]~82_combout\) # ((\u_alu|ALUout_o[1]~83_combout\ & \u_alu|ALUout_o[6]~88_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~83_combout\,
	datab => \u_alu|ALUout_o[6]~88_combout\,
	datac => ALUFN_q(4),
	datad => \u_alu|ALUout_o[6]~82_combout\,
	combout => \u_alu|ALUout_o[6]~89_combout\);

-- Location: LCCOMB_X77_Y72_N24
\u_alu|ALUout_o[6]~90\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[6]~90_combout\ = (\u_alu|ALUout_o[6]~89_combout\) # ((ALUFN_q(3) & (\u_alu|ALUout_o[6]~41_combout\ & \u_alu|U_AdderSub|fa_gen:6:FAi|s~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(3),
	datab => \u_alu|ALUout_o[6]~41_combout\,
	datac => \u_alu|U_AdderSub|fa_gen:6:FAi|s~combout\,
	datad => \u_alu|ALUout_o[6]~89_combout\,
	combout => \u_alu|ALUout_o[6]~90_combout\);

-- Location: LCCOMB_X77_Y72_N10
\ALUout_o~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~6_combout\ = (!\rst_i~input_o\ & \u_alu|ALUout_o[6]~90_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datad => \u_alu|ALUout_o[6]~90_combout\,
	combout => \ALUout_o~6_combout\);

-- Location: FF_X77_Y72_N11
\ALUout_o[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[6]~reg0_q\);

-- Location: IOIBUF_X87_Y73_N1
\X_i[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X_i(7),
	o => \X_i[7]~input_o\);

-- Location: LCCOMB_X83_Y72_N16
\X_q~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \X_q~7_combout\ = (!\rst_i~input_o\ & \X_i[7]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_i~input_o\,
	datac => \X_i[7]~input_o\,
	combout => \X_q~7_combout\);

-- Location: FF_X83_Y72_N17
\X_q[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \X_q~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => X_q(7));

-- Location: LCCOMB_X79_Y70_N0
\u_alu|ALUout_o[7]~91\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~91_combout\ = (ALUFN_q(2) & (!ALUFN_q(1) & ((!X_q(7)) # (!Y_q(7))))) # (!ALUFN_q(2) & ((Y_q(7) & ((!X_q(7)) # (!ALUFN_q(1)))) # (!Y_q(7) & ((X_q(7))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(7),
	datab => ALUFN_q(2),
	datac => ALUFN_q(1),
	datad => X_q(7),
	combout => \u_alu|ALUout_o[7]~91_combout\);

-- Location: LCCOMB_X79_Y70_N18
\u_alu|ALUout_o[7]~92\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~92_combout\ = (Y_q(7) & (((ALUFN_q(1) & X_q(7))))) # (!Y_q(7) & ((ALUFN_q(2) & ((!X_q(7)))) # (!ALUFN_q(2) & (!ALUFN_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000101000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(7),
	datab => ALUFN_q(2),
	datac => ALUFN_q(1),
	datad => X_q(7),
	combout => \u_alu|ALUout_o[7]~92_combout\);

-- Location: LCCOMB_X79_Y70_N20
\u_alu|ALUout_o[7]~93\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~93_combout\ = (ALUFN_q(3) & ((ALUFN_q(0) & (\u_alu|ALUout_o[7]~91_combout\)) # (!ALUFN_q(0) & ((\u_alu|ALUout_o[7]~92_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => \u_alu|ALUout_o[7]~91_combout\,
	datac => ALUFN_q(3),
	datad => \u_alu|ALUout_o[7]~92_combout\,
	combout => \u_alu|ALUout_o[7]~93_combout\);

-- Location: LCCOMB_X79_Y71_N18
\u_alu|ALUout_o[7]~94\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~94_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(1) & (Y_q(5))) # (!X_q(1) & ((Y_q(7)))))) # (!\u_alu|Equal4~1_combout\ & (((Y_q(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(5),
	datab => Y_q(7),
	datac => \u_alu|Equal4~1_combout\,
	datad => X_q(1),
	combout => \u_alu|ALUout_o[7]~94_combout\);

-- Location: LCCOMB_X79_Y71_N4
\u_alu|ALUout_o[7]~95\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~95_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (\u_alu|ALUout_o[6]~85_combout\)) # (!X_q(0) & ((\u_alu|ALUout_o[7]~94_combout\))))) # (!\u_alu|Equal4~1_combout\ & (((\u_alu|ALUout_o[7]~94_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal4~1_combout\,
	datab => \u_alu|ALUout_o[6]~85_combout\,
	datac => X_q(0),
	datad => \u_alu|ALUout_o[7]~94_combout\,
	combout => \u_alu|ALUout_o[7]~95_combout\);

-- Location: LCCOMB_X79_Y71_N30
\u_alu|ALUout_o[7]~96\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~96_combout\ = (ALUFN_q(0) & (((\u_alu|U_Shifter|sr[2][7]~5_combout\)))) # (!ALUFN_q(0) & (\u_alu|Equal4~1_combout\ & (\u_alu|ALUout_o[7]~95_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal4~1_combout\,
	datab => ALUFN_q(0),
	datac => \u_alu|ALUout_o[7]~95_combout\,
	datad => \u_alu|U_Shifter|sr[2][7]~5_combout\,
	combout => \u_alu|ALUout_o[7]~96_combout\);

-- Location: LCCOMB_X79_Y71_N8
\u_alu|ALUout_o[7]~97\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~97_combout\ = (\u_alu|X_shifter[2]~0_combout\ & (((\u_alu|ALUout_o[7]~96_combout\)))) # (!\u_alu|X_shifter[2]~0_combout\ & (\u_alu|U_Shifter|sl[2][3]~14_combout\ & ((!ALUFN_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|X_shifter[2]~0_combout\,
	datab => \u_alu|U_Shifter|sl[2][3]~14_combout\,
	datac => \u_alu|ALUout_o[7]~96_combout\,
	datad => ALUFN_q(0),
	combout => \u_alu|ALUout_o[7]~97_combout\);

-- Location: LCCOMB_X79_Y70_N30
\u_alu|ALUout_o[7]~98\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~98_combout\ = (ALUFN_q(4) & ((\u_alu|ALUout_o[7]~93_combout\) # ((\u_alu|ALUout_o[1]~83_combout\ & \u_alu|ALUout_o[7]~97_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => \u_alu|ALUout_o[7]~93_combout\,
	datac => \u_alu|ALUout_o[1]~83_combout\,
	datad => \u_alu|ALUout_o[7]~97_combout\,
	combout => \u_alu|ALUout_o[7]~98_combout\);

-- Location: LCCOMB_X80_Y72_N14
\u_alu|U_AdderSub|X_xor[7]\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|X_xor\(7) = \u_alu|U_AdderSub|carry[0]~0_combout\ $ (((!\u_alu|U_AdderSub|X_mux~2_combout\ & (X_q(7) & \u_alu|Equal4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|carry[0]~0_combout\,
	datab => \u_alu|U_AdderSub|X_mux~2_combout\,
	datac => X_q(7),
	datad => \u_alu|Equal4~0_combout\,
	combout => \u_alu|U_AdderSub|X_xor\(7));

-- Location: LCCOMB_X79_Y70_N8
\u_alu|Cflag_o~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Cflag_o~4_combout\ = ((!ALUFN_q(0) & !ALUFN_q(1))) # (!ALUFN_q(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(0),
	datab => ALUFN_q(2),
	datac => ALUFN_q(1),
	combout => \u_alu|Cflag_o~4_combout\);

-- Location: LCCOMB_X79_Y70_N24
\u_alu|U_AdderSub|Y_mux[7]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|Y_mux[7]~3_combout\ = (Y_q(7) & (!ALUFN_q(4) & (ALUFN_q(3) & !\u_alu|Equal9~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(7),
	datab => ALUFN_q(4),
	datac => ALUFN_q(3),
	datad => \u_alu|Equal9~0_combout\,
	combout => \u_alu|U_AdderSub|Y_mux[7]~3_combout\);

-- Location: LCCOMB_X76_Y71_N2
\u_alu|U_AdderSub|fa_gen:6:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:6:FAi|cout~0_combout\ = (!ALUFN_q(4) & (ALUFN_q(3) & Y_q(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(4),
	datac => ALUFN_q(3),
	datad => Y_q(6),
	combout => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~0_combout\);

-- Location: LCCOMB_X77_Y72_N26
\u_alu|U_AdderSub|fa_gen:6:FAi|cout~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:6:FAi|cout~1_combout\ = (\u_alu|U_AdderSub|X_xor\(5) & ((\u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\) # ((!\u_alu|Equal9~0_combout\ & \u_alu|Y_adder[5]~4_combout\)))) # (!\u_alu|U_AdderSub|X_xor\(5) & (!\u_alu|Equal9~0_combout\ 
-- & (\u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\ & \u_alu|Y_adder[5]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal9~0_combout\,
	datab => \u_alu|U_AdderSub|X_xor\(5),
	datac => \u_alu|U_AdderSub|fa_gen:4:FAi|cout~0_combout\,
	datad => \u_alu|Y_adder[5]~4_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~1_combout\);

-- Location: LCCOMB_X77_Y72_N20
\u_alu|U_AdderSub|fa_gen:6:FAi|cout~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\ = (\u_alu|U_AdderSub|fa_gen:6:FAi|cout~1_combout\ & ((\u_alu|U_AdderSub|X_xor\(6)) # ((!\u_alu|Equal9~0_combout\ & \u_alu|U_AdderSub|fa_gen:6:FAi|cout~0_combout\)))) # 
-- (!\u_alu|U_AdderSub|fa_gen:6:FAi|cout~1_combout\ & (!\u_alu|Equal9~0_combout\ & (\u_alu|U_AdderSub|fa_gen:6:FAi|cout~0_combout\ & \u_alu|U_AdderSub|X_xor\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal9~0_combout\,
	datab => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~0_combout\,
	datac => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~1_combout\,
	datad => \u_alu|U_AdderSub|X_xor\(6),
	combout => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\);

-- Location: LCCOMB_X77_Y72_N14
\u_alu|U_AdderSub|res_o[7]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|res_o[7]~0_combout\ = (\u_alu|Cflag_o~4_combout\ & (\u_alu|U_AdderSub|X_xor\(7) $ (\u_alu|U_AdderSub|Y_mux[7]~3_combout\ $ (\u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|X_xor\(7),
	datab => \u_alu|Cflag_o~4_combout\,
	datac => \u_alu|U_AdderSub|Y_mux[7]~3_combout\,
	datad => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\,
	combout => \u_alu|U_AdderSub|res_o[7]~0_combout\);

-- Location: LCCOMB_X79_Y70_N12
\ALUout_o~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o~7_combout\ = (!\rst_i~input_o\ & ((\u_alu|ALUout_o[7]~98_combout\) # ((\u_alu|Equal4~0_combout\ & \u_alu|U_AdderSub|res_o[7]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[7]~98_combout\,
	datab => \rst_i~input_o\,
	datac => \u_alu|Equal4~0_combout\,
	datad => \u_alu|U_AdderSub|res_o[7]~0_combout\,
	combout => \ALUout_o~7_combout\);

-- Location: LCCOMB_X79_Y70_N2
\ALUout_o[7]~reg0feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \ALUout_o[7]~reg0feeder_combout\ = \ALUout_o~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ALUout_o~7_combout\,
	combout => \ALUout_o[7]~reg0feeder_combout\);

-- Location: FF_X79_Y70_N3
\ALUout_o[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o[7]~reg0feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALUout_o[7]~reg0_q\);

-- Location: FF_X79_Y70_N13
\Nflag_o~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \ALUout_o~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Nflag_o~reg0_q\);

-- Location: LCCOMB_X77_Y71_N8
\u_alu|Cflag_o~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Cflag_o~5_combout\ = (X_q(2)) # ((X_q(0)) # (X_q(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(2),
	datab => X_q(0),
	datad => X_q(1),
	combout => \u_alu|Cflag_o~5_combout\);

-- Location: LCCOMB_X75_Y72_N22
\u_alu|U_Shifter|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Add0~0_combout\ = \u_alu|X_shifter[2]~0_combout\ $ (((X_q(1)) # (X_q(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => X_q(1),
	datac => \u_alu|X_shifter[2]~0_combout\,
	datad => X_q(0),
	combout => \u_alu|U_Shifter|Add0~0_combout\);

-- Location: LCCOMB_X75_Y72_N0
\u_alu|U_Shifter|sl[1][0]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~20_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & ((Y_q(0)))) # (!X_q(0) & (Y_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(1),
	datab => \u_alu|Equal4~1_combout\,
	datac => Y_q(0),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|sl[1][0]~20_combout\);

-- Location: LCCOMB_X75_Y72_N2
\u_alu|U_Shifter|Add0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Add0~1_combout\ = (ALUFN_q(4) & (!ALUFN_q(3) & (X_q(0) $ (X_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ALUFN_q(4),
	datab => X_q(0),
	datac => X_q(1),
	datad => ALUFN_q(3),
	combout => \u_alu|U_Shifter|Add0~1_combout\);

-- Location: LCCOMB_X75_Y72_N4
\u_alu|U_Shifter|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Mux0~0_combout\ = (\u_alu|U_Shifter|Add0~0_combout\ & (((\u_alu|U_Shifter|Add0~1_combout\)))) # (!\u_alu|U_Shifter|Add0~0_combout\ & ((\u_alu|U_Shifter|Add0~1_combout\ & (\u_alu|U_Shifter|sl[1][0]~20_combout\)) # 
-- (!\u_alu|U_Shifter|Add0~1_combout\ & ((\u_alu|U_Shifter|sl[1][0]~17_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|Add0~0_combout\,
	datab => \u_alu|U_Shifter|sl[1][0]~20_combout\,
	datac => \u_alu|U_Shifter|sl[1][0]~17_combout\,
	datad => \u_alu|U_Shifter|Add0~1_combout\,
	combout => \u_alu|U_Shifter|Mux0~0_combout\);

-- Location: LCCOMB_X79_Y71_N10
\u_alu|U_Shifter|sl[1][0]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~19_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(6))) # (!X_q(0) & ((Y_q(7))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(6),
	datab => Y_q(7),
	datac => X_q(0),
	datad => \u_alu|Equal4~1_combout\,
	combout => \u_alu|U_Shifter|sl[1][0]~19_combout\);

-- Location: LCCOMB_X75_Y72_N14
\u_alu|U_Shifter|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Mux0~1_combout\ = (\u_alu|U_Shifter|Add0~0_combout\ & ((\u_alu|U_Shifter|Mux0~0_combout\ & (\u_alu|U_Shifter|sl[1][0]~18_combout\)) # (!\u_alu|U_Shifter|Mux0~0_combout\ & ((\u_alu|U_Shifter|sl[1][0]~19_combout\))))) # 
-- (!\u_alu|U_Shifter|Add0~0_combout\ & (((\u_alu|U_Shifter|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|Add0~0_combout\,
	datab => \u_alu|U_Shifter|sl[1][0]~18_combout\,
	datac => \u_alu|U_Shifter|Mux0~0_combout\,
	datad => \u_alu|U_Shifter|sl[1][0]~19_combout\,
	combout => \u_alu|U_Shifter|Mux0~1_combout\);

-- Location: LCCOMB_X75_Y72_N8
\u_alu|U_Shifter|Add1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Add1~0_combout\ = \u_alu|X_shifter[2]~0_combout\ $ (((\u_alu|Equal4~1_combout\ & ((X_q(1)) # (X_q(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011001101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|X_shifter[2]~0_combout\,
	datab => \u_alu|Equal4~1_combout\,
	datac => X_q(1),
	datad => X_q(0),
	combout => \u_alu|U_Shifter|Add1~0_combout\);

-- Location: LCCOMB_X79_Y71_N28
\u_alu|U_Shifter|sl[1][0]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|sl[1][0]~21_combout\ = (\u_alu|Equal4~1_combout\ & ((X_q(0) & (Y_q(7))) # (!X_q(0) & ((Y_q(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(0),
	datab => Y_q(7),
	datac => \u_alu|Equal4~1_combout\,
	datad => Y_q(6),
	combout => \u_alu|U_Shifter|sl[1][0]~21_combout\);

-- Location: LCCOMB_X75_Y72_N18
\u_alu|U_Shifter|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Mux1~0_combout\ = (\u_alu|U_Shifter|Add0~1_combout\ & (((\u_alu|U_Shifter|Add1~0_combout\) # (\u_alu|U_Shifter|sl[1][0]~21_combout\)))) # (!\u_alu|U_Shifter|Add0~1_combout\ & (\u_alu|U_Shifter|sl[1][0]~8_combout\ & 
-- (!\u_alu|U_Shifter|Add1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~8_combout\,
	datab => \u_alu|U_Shifter|Add0~1_combout\,
	datac => \u_alu|U_Shifter|Add1~0_combout\,
	datad => \u_alu|U_Shifter|sl[1][0]~21_combout\,
	combout => \u_alu|U_Shifter|Mux1~0_combout\);

-- Location: LCCOMB_X75_Y72_N28
\u_alu|U_Shifter|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_Shifter|Mux1~1_combout\ = (\u_alu|U_Shifter|Mux1~0_combout\ & (((\u_alu|U_Shifter|sl[1][0]~3_combout\) # (!\u_alu|U_Shifter|Add1~0_combout\)))) # (!\u_alu|U_Shifter|Mux1~0_combout\ & (\u_alu|U_Shifter|sl[1][0]~2_combout\ & 
-- (\u_alu|U_Shifter|Add1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_Shifter|sl[1][0]~2_combout\,
	datab => \u_alu|U_Shifter|Mux1~0_combout\,
	datac => \u_alu|U_Shifter|Add1~0_combout\,
	datad => \u_alu|U_Shifter|sl[1][0]~3_combout\,
	combout => \u_alu|U_Shifter|Mux1~1_combout\);

-- Location: LCCOMB_X75_Y72_N30
\u_alu|Cflag_o~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Cflag_o~6_combout\ = (\u_alu|Cflag_o~5_combout\ & ((ALUFN_q(0) & (\u_alu|U_Shifter|Mux0~1_combout\)) # (!ALUFN_q(0) & ((\u_alu|U_Shifter|Mux1~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Cflag_o~5_combout\,
	datab => \u_alu|U_Shifter|Mux0~1_combout\,
	datac => ALUFN_q(0),
	datad => \u_alu|U_Shifter|Mux1~1_combout\,
	combout => \u_alu|Cflag_o~6_combout\);

-- Location: LCCOMB_X79_Y70_N26
\u_alu|Cflag_o~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Cflag_o~8_combout\ = (\u_alu|Cflag_o~4_combout\ & (ALUFN_q(3) & !ALUFN_q(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_alu|Cflag_o~4_combout\,
	datac => ALUFN_q(3),
	datad => ALUFN_q(4),
	combout => \u_alu|Cflag_o~8_combout\);

-- Location: LCCOMB_X79_Y70_N10
\u_alu|Y_adder[7]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Y_adder[7]~5_combout\ = (!ALUFN_q(4) & (ALUFN_q(3) & Y_q(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ALUFN_q(4),
	datac => ALUFN_q(3),
	datad => Y_q(7),
	combout => \u_alu|Y_adder[7]~5_combout\);

-- Location: LCCOMB_X79_Y70_N28
\u_alu|U_AdderSub|fa_gen:7:FAi|cout~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|U_AdderSub|fa_gen:7:FAi|cout~0_combout\ = (\u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\ & ((\u_alu|U_AdderSub|X_xor\(7)) # ((\u_alu|Y_adder[7]~5_combout\ & !\u_alu|Equal9~0_combout\)))) # (!\u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\ & 
-- (\u_alu|Y_adder[7]~5_combout\ & (\u_alu|U_AdderSub|X_xor\(7) & !\u_alu|Equal9~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Y_adder[7]~5_combout\,
	datab => \u_alu|U_AdderSub|fa_gen:6:FAi|cout~2_combout\,
	datac => \u_alu|U_AdderSub|X_xor\(7),
	datad => \u_alu|Equal9~0_combout\,
	combout => \u_alu|U_AdderSub|fa_gen:7:FAi|cout~0_combout\);

-- Location: LCCOMB_X79_Y70_N16
\u_alu|Cflag_o~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Cflag_o~7_combout\ = (\u_alu|Cflag_o~8_combout\ & (((\u_alu|U_AdderSub|fa_gen:7:FAi|cout~0_combout\)))) # (!\u_alu|Cflag_o~8_combout\ & (\u_alu|ALUout_o[1]~49_combout\ & (\u_alu|Cflag_o~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~49_combout\,
	datab => \u_alu|Cflag_o~6_combout\,
	datac => \u_alu|Cflag_o~8_combout\,
	datad => \u_alu|U_AdderSub|fa_gen:7:FAi|cout~0_combout\,
	combout => \u_alu|Cflag_o~7_combout\);

-- Location: FF_X79_Y70_N17
\Cflag_o~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \u_alu|Cflag_o~7_combout\,
	sclr => \rst_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Cflag_o~reg0_q\);

-- Location: LCCOMB_X76_Y72_N8
\u_alu|Equal14~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal14~0_combout\ = (\u_alu|ALUout_o[1]~49_combout\ & ((\u_alu|U_Shifter|res_inter[1]~3_combout\) # (\u_alu|ALUout_o[0]~48_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[1]~49_combout\,
	datac => \u_alu|U_Shifter|res_inter[1]~3_combout\,
	datad => \u_alu|ALUout_o[0]~48_combout\,
	combout => \u_alu|Equal14~0_combout\);

-- Location: LCCOMB_X76_Y72_N26
\u_alu|Equal14~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal14~1_combout\ = (!\u_alu|ALUout_o[0]~103_combout\ & (!\u_alu|ALUout_o[1]~52_combout\ & (!\u_alu|Equal14~0_combout\ & !\u_alu|ALUout_o[4]~71_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[0]~103_combout\,
	datab => \u_alu|ALUout_o[1]~52_combout\,
	datac => \u_alu|Equal14~0_combout\,
	datad => \u_alu|ALUout_o[4]~71_combout\,
	combout => \u_alu|Equal14~1_combout\);

-- Location: LCCOMB_X76_Y72_N30
\u_alu|ALUout_o[7]~102\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|ALUout_o[7]~102_combout\ = (\u_alu|ALUout_o[7]~98_combout\) # ((\u_alu|U_AdderSub|res_o[7]~0_combout\ & (!ALUFN_q(4) & ALUFN_q(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|U_AdderSub|res_o[7]~0_combout\,
	datab => ALUFN_q(4),
	datac => ALUFN_q(3),
	datad => \u_alu|ALUout_o[7]~98_combout\,
	combout => \u_alu|ALUout_o[7]~102_combout\);

-- Location: LCCOMB_X76_Y72_N12
\u_alu|Equal14~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal14~2_combout\ = (!\u_alu|ALUout_o[5]~79_combout\ & (!\u_alu|ALUout_o[3]~60_combout\ & !\u_alu|ALUout_o[2]~56_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|ALUout_o[5]~79_combout\,
	datac => \u_alu|ALUout_o[3]~60_combout\,
	datad => \u_alu|ALUout_o[2]~56_combout\,
	combout => \u_alu|Equal14~2_combout\);

-- Location: LCCOMB_X76_Y72_N24
\u_alu|Equal14~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Equal14~3_combout\ = (\u_alu|Equal14~1_combout\ & (!\u_alu|ALUout_o[6]~90_combout\ & (!\u_alu|ALUout_o[7]~102_combout\ & \u_alu|Equal14~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Equal14~1_combout\,
	datab => \u_alu|ALUout_o[6]~90_combout\,
	datac => \u_alu|ALUout_o[7]~102_combout\,
	datad => \u_alu|Equal14~2_combout\,
	combout => \u_alu|Equal14~3_combout\);

-- Location: FF_X76_Y72_N25
\Zflag_o~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \u_alu|Equal14~3_combout\,
	sclr => \rst_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Zflag_o~reg0_q\);

-- Location: LCCOMB_X79_Y70_N22
\u_alu|v_b_msb~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|v_b_msb~0_combout\ = (X_q(7) & ((ALUFN_q(2)) # ((!ALUFN_q(1) & !ALUFN_q(0))))) # (!X_q(7) & ((ALUFN_q(2) & (!ALUFN_q(1) & !ALUFN_q(0))) # (!ALUFN_q(2) & (ALUFN_q(1) $ (ALUFN_q(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => X_q(7),
	datab => ALUFN_q(2),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|v_b_msb~0_combout\);

-- Location: LCCOMB_X80_Y70_N18
\u_alu|v_a_msb~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|v_a_msb~0_combout\ = (Y_q(7) & ((ALUFN_q(2)) # ((ALUFN_q(0)) # (!ALUFN_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Y_q(7),
	datab => ALUFN_q(2),
	datac => ALUFN_q(1),
	datad => ALUFN_q(0),
	combout => \u_alu|v_a_msb~0_combout\);

-- Location: LCCOMB_X77_Y72_N16
\u_alu|Vflag_o~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_alu|Vflag_o~0_combout\ = (\u_alu|Cflag_o~8_combout\ & ((\u_alu|v_b_msb~0_combout\ & (!\u_alu|U_AdderSub|res_o[7]~0_combout\ & \u_alu|v_a_msb~0_combout\)) # (!\u_alu|v_b_msb~0_combout\ & (\u_alu|U_AdderSub|res_o[7]~0_combout\ & 
-- !\u_alu|v_a_msb~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Cflag_o~8_combout\,
	datab => \u_alu|v_b_msb~0_combout\,
	datac => \u_alu|U_AdderSub|res_o[7]~0_combout\,
	datad => \u_alu|v_a_msb~0_combout\,
	combout => \u_alu|Vflag_o~0_combout\);

-- Location: FF_X77_Y72_N17
\Vflag_o~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_i~inputclkctrl_outclk\,
	d => \u_alu|Vflag_o~0_combout\,
	sclr => \rst_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Vflag_o~reg0_q\);

ww_ALUout_o(0) <= \ALUout_o[0]~output_o\;

ww_ALUout_o(1) <= \ALUout_o[1]~output_o\;

ww_ALUout_o(2) <= \ALUout_o[2]~output_o\;

ww_ALUout_o(3) <= \ALUout_o[3]~output_o\;

ww_ALUout_o(4) <= \ALUout_o[4]~output_o\;

ww_ALUout_o(5) <= \ALUout_o[5]~output_o\;

ww_ALUout_o(6) <= \ALUout_o[6]~output_o\;

ww_ALUout_o(7) <= \ALUout_o[7]~output_o\;

ww_Nflag_o <= \Nflag_o~output_o\;

ww_Cflag_o <= \Cflag_o~output_o\;

ww_Zflag_o <= \Zflag_o~output_o\;

ww_Vflag_o <= \Vflag_o~output_o\;
END structure;


