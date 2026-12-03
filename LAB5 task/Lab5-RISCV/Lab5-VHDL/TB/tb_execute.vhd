-- tb_execute.vhd
-- Focused unit testbench for the EXECUTE module (the ALU), Lab5 Part 1.
--
-- Style follows the Lab4 reference TB: a deterministic in-source "program"
-- (OP_prog) is walked one operation per step, with matching operands in
-- A_prog / B_prog and the expected ALU result in EXP_prog. No external
-- files, no randomness, no ITCM/DTCM .hex required.
--
-- EXECUTE is purely combinational, so each vector is applied and then
-- checked after a settle delay. Focus is the new RV32IM 'mul' operation
-- (16x16 -> 32 via four 8-bit multipliers), plus a few sanity ALU ops.
--
-- A single "run 1 us" shows everything.

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;
USE work.aux_package.all;
USE work.const_package.all;
USE work.cond_compilation_package.all;
-------------------------------------------------------------------------------
ENTITY tb_execute IS
	CONSTANT DATA_BUS_WIDTH : INTEGER := 32;
	CONSTANT PC_WIDTH       : INTEGER := G_PC_WIDTH;
	CONSTANT N_TESTS        : INTEGER := 10;   -- (number of vectors) - 1
END tb_execute;
-------------------------------------------------------------------------------
ARCHITECTURE rtb OF tb_execute IS
	TYPE op_mem  IS ARRAY (0 TO N_TESTS) OF STD_LOGIC_VECTOR(4 DOWNTO 0);
	TYPE dat_mem IS ARRAY (0 TO N_TESTS) OF STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

	-- "Instruction cache": one ALU op per row
	CONSTANT OP_prog : op_mem := (
		ALU_MUL, ALU_MUL, ALU_MUL, ALU_MUL, ALU_MUL,   -- 0..4 multiply tests
		ALU_MUL, ALU_MUL, ALU_MUL,                     -- 5..7 multiply tests
		ALU_ADD, ALU_SUB, ALU_AND);                    -- 8..10 sanity (non-mul) ops

	-- Operand A  (read_data1_i)
	CONSTANT A_prog : dat_mem := (
		x"00000003", x"000000FF", x"00000100", x"0000FFFF", x"0000ABCD",
		x"FFFF1234", x"00001234", x"00000080",
		x"00000005", x"0000000A", x"000000F0");
	-- Operand B  (read_data2_i)
	CONSTANT B_prog : dat_mem := (
		x"00000005", x"000000FF", x"00000100", x"0000FFFF", x"00000010",
		x"00000001", x"00005678", x"00000080",
		x"00000007", x"00000003", x"0000000F");
	-- Expected alu_res_o
	CONSTANT EXP_prog : dat_mem := (
		x"0000000F",  -- 3 * 5                       = 0x0000000F
		x"0000FE01",  -- 255 * 255                   = 0x0000FE01   (unsigned byte trap)
		x"00010000",  -- 0x100 * 0x100 (P3 path)     = 0x00010000
		x"FFFE0001",  -- 0xFFFF * 0xFFFF (max, MSB=1) = 0xFFFE0001
		x"000ABCD0",  -- 0xABCD * 0x10               = 0x000ABCD0   (both bytes >= 0x80)
		x"00001234",  -- lower-16 only: 0x1234 * 1   = 0x00001234   (upper bits ignored)
		x"06260060",  -- 0x1234 * 0x5678             = 0x06260060
		x"00004000",  -- 0x80 * 0x80                 = 0x00004000   (byte = -128 if signed)
		x"0000000C",  -- 5 + 7                        = 0x0000000C
		x"00000007",  -- 10 - 3                       = 0x00000007
		x"00000000"); -- 0xF0 AND 0x0F                = 0x00000000

	CONSTANT STEP : TIME := 50 ns;

	-- DUT ports
	SIGNAL read_data1_i  : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0) := (OTHERS => '0');
	SIGNAL read_data2_i  : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0) := (OTHERS => '0');
	SIGNAL sign_extend_i : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0) := (OTHERS => '0');
	SIGNAL UpperIm_ctrl_i: STD_LOGIC_VECTOR(1 DOWNTO 0) := "00";
	SIGNAL ALUOp_ctrl_i  : STD_LOGIC_VECTOR(4 DOWNTO 0) := (OTHERS => '0');
	SIGNAL ALUSrc_ctrl_i : STD_LOGIC := '0';
	SIGNAL pc_i          : STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0) := (OTHERS => '0');

	SIGNAL brTaken_o     : STD_LOGIC;
	SIGNAL alu_res_o     : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL addr_gen_o    : STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
BEGIN
	-- DUT: the ALU under test
	dut : Execute
		GENERIC MAP (
			DATA_BUS_WIDTH => DATA_BUS_WIDTH,
			PC_WIDTH       => PC_WIDTH
		)
		PORT MAP (
			read_data1_i   => read_data1_i,
			read_data2_i   => read_data2_i,
			sign_extend_i  => sign_extend_i,
			UpperIm_ctrl_i => UpperIm_ctrl_i,
			ALUOp_ctrl_i   => ALUOp_ctrl_i,
			ALUSrc_ctrl_i  => ALUSrc_ctrl_i,
			pc_i           => pc_i,
			brTaken_o      => brTaken_o,
			alu_res_o      => alu_res_o,
			addr_gen_o     => addr_gen_o
		);

	-- Stimulus + self-check
	stim : PROCESS
		VARIABLE errors : INTEGER := 0;
	BEGIN
		-- Fixed control: A = read_data1, B = read_data2 (register-register op)
		UpperIm_ctrl_i <= "00";   -- ain = read_data1_i
		ALUSrc_ctrl_i  <= '0';    -- bin = read_data2_i (not the immediate)
		sign_extend_i  <= (OTHERS => '0');
		pc_i           <= (OTHERS => '0');
		WAIT FOR STEP;

		FOR i IN 0 TO N_TESTS LOOP
			ALUOp_ctrl_i <= OP_prog(i);
			read_data1_i <= A_prog(i);
			read_data2_i <= B_prog(i);
			WAIT FOR STEP;                       -- let the combinational ALU settle

			ASSERT alu_res_o = EXP_prog(i)
				REPORT "MISMATCH at step " & INTEGER'IMAGE(i)
				SEVERITY ERROR;
			IF alu_res_o /= EXP_prog(i) THEN
				errors := errors + 1;
			END IF;
		END LOOP;

		IF errors = 0 THEN
			ASSERT FALSE REPORT "ALL TESTS PASSED" SEVERITY NOTE;
		ELSE
			ASSERT FALSE
				REPORT "FAILED: " & INTEGER'IMAGE(errors) & " mismatch(es)"
				SEVERITY FAILURE;
		END IF;
		WAIT;
	END PROCESS;

END architecture rtb;
