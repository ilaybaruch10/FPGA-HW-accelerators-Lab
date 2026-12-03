# RV32IM DUT — Single-Cycle → 5-Stage Pipeline: File-by-File Change Log

This document describes every DUT source file of the pipelined RV32IM core
(`Lab5-VHDL_PIPELINED/DUT`) relative to the single-cycle baseline
(`Lab5-VHDL/DUT`). Line numbers refer to the **pipelined** files unless noted.

Pipeline stages: **IF → ID → EX → MEM → WB**. Branches/jumps are resolved in
stage 4 (MEM); full forwarding + a load/mul-use interlock handle data hazards;
the 16-bit multiplier is split across EX and MEM.

Legend: 🟢 unchanged · 🟡 modified · 🔵 new

---

## Summary table

| File | Status | One-line summary |
|------|--------|------------------|
| `cond_compilation_package.vhd` | 🟢 unchanged | Build/config constants. |
| `const_package.vhd` | 🟢 unchanged | Opcodes, ALU-op codes, instruction masks. |
| `PLL.vhd` | 🟢 unchanged | PLL (FPGA only, `G_MODELSIM=0`). |
| `CONTROL.VHD` | 🟢 unchanged | Combinational decoder (outputs grouped/registered by the core). |
| `DMEMORY.VHD` | 🟡 path only | DTCM logic identical; only the `init_file` string changed. |
| `IFETCH.VHD` | 🟡 modified | Branch resolution moved out to MEM; added PC-hold + flush redirect. |
| `IDECODE.VHD` | 🟡 modified | RF writes on `not(clk)` from WB; write-back mux removed. |
| `EXECUTE.VHD` | 🟡 modified | Added 3:1 forwarding muxes; removed combinational multiplier. |
| `RV32I_CORE.vhd` | 🟡 rewritten | Structural pipeline: registers, forwarding, interlock, flush, counters. |
| `aux_package.vhd` | 🟡 modified | Updated changed components + added the new ones. |
| `MULT.vhd` | 🔵 new | 2-stage 16-bit multiplier (`mult_stage1` EX, `mult_stage2` MEM). |
| `HAZARD.vhd` | 🔵 new | `forwarding_unit` + `stall_unit`. |
| `PIPE_REGS.vhd` | 🔵 new | `reg_id_ex`, `reg_ex_mem`, `reg_mem_wb` boundary registers. |

---

# 🟢 Unchanged files

These compile and behave exactly as in the single-cycle design:

- **`cond_compilation_package.vhd`** — memory-size/width constants and the
  8 global parameters (`G_MODELSIM`, `G_WORD_GRANULARITY`, `G_ADDRWIDTH`, …).
- **`const_package.vhd`** — RISC-V opcodes, the `ALU_*` operation codes
  (incl. `ALU_MUL`), and per-instruction match/mask constants.
- **`PLL.vhd`** — clock PLL; only instantiated when `G_MODELSIM=0`.
- **`CONTROL.VHD`** — pure combinational decoder. It already emits every control
  bit the pipeline needs (`RegDst/Link, ALUSrc, MemtoReg, RegWrite, MemRead,
  MemWrite, Branch, Jal, Jalr, UpperIm, ALUOp`). In the pipeline the **core**
  groups these into EX/M/WB sets and registers them down the pipe — the decoder
  itself does not change.

---

# 🟡 Modified files

## `DMEMORY.VHD` — DTCM (MEM stage)  *(path-only change)*

Logic is **identical** to single-cycle (single-port `altsyncram`, write on
`NOT clk`). The only edit:

- **Line 49** — `init_file` string repointed from
  `…\Lab5-VHDL\…` to `…\Lab5-VHDL_PIPELINED\…` (and `test1`/`test2` per the run).

In the pipeline it simply sits in the MEM stage, fed by EX/MEM-registered
address (`dtcm_addr_w` from `m_alures`) and store data (`m_storedata`).

---

## `IFETCH.VHD` — IF stage

**Concept change:** in single-cycle, IFETCH itself decided the next PC using the
EX outputs. In the pipeline, **branch/jump resolution moved to the MEM stage**;
IFETCH now receives an already-resolved redirect and supports a stall-hold.
The synchronous ITCM address register is the twin of the PC register, so
IFETCH's aligned `{pc_o, instruction_o}` *is* the IF/ID boundary.

### Ports (entity)
- **Removed** (were lines 27–32 single-cycle): `addr_gen_i`, `Branch_ctrl_i`,
  `brTaken_i`, `Jal_ctrl_i`, `Jalr_ctrl_i`, `alu_res_i`.
- **Added — lines 31–33:**
  ```vhdl
  PCwrite_i       : IN STD_LOGIC;                               -- '0' => hold PC (stall)
  flush_i         : IN STD_LOGIC;                               -- '1' => redirect (branch/jump taken)
  branch_target_i : IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);   -- resolved target (from MEM)
  ```

### Architecture signals
- **Removed:** `pc_plus4_q`, `pc_plus4_r` (registered PC+4) and `brTaken_w`
  (were single-cycle lines 44–48). Only `pc_q`, `next_pc_w`, `rst_q` remain
  (lines 43–46).

### Next-PC logic
- **Removed** the single-cycle PC+4 adder (`pc_plus4_r <= next_pc_w + 4`) and the
  old decision mux that used `Jalr_ctrl_i / brTaken_w / Jal_ctrl_i`
  (single-cycle lines 86–95), plus the whole `pc_plus4_q` register process
  (single-cycle lines 97–106).
- **Added — lines 88–91** the new priority mux:
  ```vhdl
  next_pc_w <= (others => '0')   WHEN rst_q = '1'      ELSE
               branch_target_i   WHEN flush_i = '1'    ELSE   -- redirect (resolved in MEM)
               pc_q              WHEN PCwrite_i = '0'  ELSE   -- stall: re-fetch held instr
               pc_q + 4;                                      -- sequential
  ```

### Outputs
- **Line 113:** `pc_plus4_o <= pc_q + 4;` (combinational) replaces the
  single-cycle `pc_plus4_o <= pc_plus4_q;` (registered).
- PC register process (lines 96–101) unchanged except it always loads
  `next_pc_w` (the hold is now encoded inside `next_pc_w`, so no enable needed).
- **Line 62:** `init_file` repointed (as in DMEMORY).

---

## `IDECODE.VHD` — ID stage (register file + immediates)

**Concept change:** the register file now writes on the **falling** clock edge
from the **WB stage**, and the write-back source mux was removed from this module
(it lives in the core's WB stage). Reads, immediate generation and sign-extension
are unchanged.

### Ports (entity)
- **Removed** (single-cycle lines 23–29): `pc_plus4_i`, `dtcm_data_rd_i`,
  `alu_res_i`, `RegDst_ctrl_i`, `RegWrite_ctrl_i`, `MemtoReg_ctrl_i`.
- **Added — lines 29–31** (the WB write port):
  ```vhdl
  wb_write_data_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
  wb_regwrite_i   : IN STD_LOGIC;
  wb_rd_i         : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
  ```

### Architecture
- **Removed** the `write_data_w` signal and the **write-back source mux**
  (single-cycle lines 43, 82–84: the `RegDst/MemtoReg` select between
  `pc+4 / alu_res / dtcm_data`). Also removed the now-unused `rd_w` signal — the
  write destination comes from `wb_rd_i`.
- Read ports (lines 75, 78), immediate fields and the `SignExt_o` select are
  **unchanged**.

### Register-file write process (lines 101–110)
- **Single-cycle:** rising edge, `RegWrite_ctrl_i`, `rd_w`, `write_data_w`.
- **Pipelined:**
  ```vhdl
  elsif (falling_edge(clk_i)) then                              -- write on not(clk)
      if (wb_regwrite_i = '1' AND wb_rd_i /= "00000") then
          RF_q(CONV_INTEGER(wb_rd_i)) <= wb_write_data_i;
      end if;
  ```
  The negedge write lets a WB→ID same-register dependency resolve with no
  forward and no stall (the `not(clk)` shown on RF in Fig.7).

---

## `EXECUTE.VHD` — EX stage (ALU + forwarding + branch-target adder)

**Concept change:** added the **3:1 forwarding muxes** ahead of the ALU and
**removed the combinational multiplier** (now the 2-stage `MULT`). The forwarded
operands are exported for the multiplier stage-1 and for store data.

### Ports (entity)
- **Added — lines 33–36** (forwarding inputs):
  ```vhdl
  exmem_fwd_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);  -- EX/MEM ALU result
  memwb_fwd_i : IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);  -- MEM/WB write-back value
  fwd_a_i     : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
  fwd_b_i     : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
  ```
- **Added — lines 42–43** (forwarded operands out):
  ```vhdl
  fwd_rs1_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);   -- mul op A
  fwd_rs2_o : OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);   -- mul op B / store data
  ```

### Architecture signals
- **Added:** `fwd_rs1_w`, `fwd_rs2_w` (forwarding-mux outputs).
- **Removed:** the multiplier partials `P0, P1, P2, P3, M` and `RESULT_M`
  (single-cycle lines 58–63).

### Forwarding muxes — **lines 76–89** (new)
```vhdl
WITH fwd_a_i SELECT
    fwd_rs1_w <= read_data1_i WHEN "00", exmem_fwd_i WHEN "01",
                 memwb_fwd_i  WHEN "10", read_data1_i WHEN OTHERS;
WITH fwd_b_i SELECT
    fwd_rs2_w <= read_data2_i WHEN "00", exmem_fwd_i WHEN "01",
                 memwb_fwd_i  WHEN "10", read_data2_i WHEN OTHERS;
fwd_rs1_o <= fwd_rs1_w;   fwd_rs2_o <= fwd_rs2_w;
```

### ALU source muxes
- The `UpperIm`/`ALUSrc` muxes now select from the **forwarded** values:
  `ain_w` uses `fwd_rs1_w` (not `read_data1_i`), `bin_w` uses `fwd_rs2_w`
  (not `read_data2_i`). (Lines ~99–106.)

### Multiplier removed
- **Removed** the combinational MULT_OP block (single-cycle lines 90–96).
- **Line 280–282:** the `ALU_MUL` case is now a don't-care:
  ```vhdl
  WHEN ALU_MUL =>  alu_res_r <= (others => '0');  brTaken_w <= '0';
  ```
  The real product is produced by `mult_stage1`/`mult_stage2` and selected in WB.

- All other ALU operations (add/sub/logic/barrel-shift/compare/branch) are
  **unchanged**; `brTaken_w` is still computed here and resolved later in MEM.

---

## `RV32I_CORE.vhd` — structural top *(rewritten)*

Single-cycle was a flat one-cycle datapath + a CLK counter. The pipelined core
wires the five stages through explicit registers and adds the hazard units,
multiplier stages, flush logic and counters. Key locations:

### Entity ports
- **Line 37:** `BPADDR_i : IN STD_LOGIC_VECTOR(7 DOWNTO 0)` (signal-tap breakpoint).
- **Lines 58–59:** `STCNT_o`, `FHCNT_o : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)`
  (stall / flush counters). Existing ports retained.

### Instances (new structure)
- **Line 196 `IFE`** — `Ifetch` with `PCwrite_i=>pcwrite_w`, `flush_i=>flush_w`,
  `branch_target_i=>branch_target_w` (lines 208–210).
- **Lines 224 / 241 `CTL` / `ID`** — `control` + `Idecode`; `Idecode`'s WB port
  driven by `wb_data / w_regwrite / w_rd`.
- **Line 262 `IDEX` (`reg_id_ex`)** — flushed by `idex_flush_w` (line 260:
  `idex_flush_w <= stall_w OR flush_w` — stall bubble OR branch flush).
- **Line 285 `FWD` (`forwarding_unit`)** — inputs include `m_is_alu` (line 288).
- **Line 273 `EXE` (`Execute`)** — `exmem_fwd_i=>m_alures`, `memwb_fwd_i=>wb_data`,
  `fwd_a_i/fwd_b_i` from `FWD`.
- **Line 305 `MUL1` (`mult_stage1`)** — fed by `ex_fwdrs1/ex_fwdrs2`.
- **Line 312 `EXMEM` (`reg_ex_mem`)** — flushed by `flush_w` only (line 315).
- **Line 339 `MEM` (`dmemory`)** — addr `dtcm_addr_w`, write data `m_storedata`.
- **Line 356 `MUL2` (`mult_stage2`)** — fed by EX/MEM partials → `mulres_mem`.
- **Line 371 `MEMWB` (`reg_mem_wb`)**, **Line 394 `HAZ` (`stall_unit`)**.

### Branch / jump resolution (MEM) — **lines 361–366**
```vhdl
flush_w         <= (m_branch AND m_brtaken) OR m_jal OR m_jalr;
branch_target_w <= m_alures(PC_WIDTH-1 DOWNTO 0) WHEN m_jalr = '1'   -- jalr target
                   ELSE m_addrgen;                                   -- branch/jal target
m_is_alu        <= m_regwrite AND (NOT m_memtoreg) AND (NOT m_ismul) AND (NOT m_link);
```
`flush_w` clears `reg_id_ex` + `reg_ex_mem` and redirects the PC (3-cycle penalty).
`m_is_alu` gates EX/MEM forwarding so a load/mul producer is not forwarded early.

### Write-back mux (WB) — **lines 386–389**
```vhdl
wb_data <= w_dtcm                     WHEN w_memtoreg = '1' ELSE  -- load
           w_mulres                   WHEN w_ismul   = '1' ELSE  -- mul
           (ZEROS_DBUS2PCADDR & w_pc4) WHEN w_link    = '1' ELSE  -- jal/jalr link (pc+4)
           w_alures;                                              -- alu
```

### Counters — **lines 404–417**
CLK counter retained; **added** `stcnt_q` (increments while `stall_w`) and
`fhcnt_q` (increments while `flush_w`), both reset-cleared. Exported on
lines 443–444. `is_mul_id <= '1' WHEN c_aluop = ALU_MUL ELSE '0'` feeds the
interlock and the WB mux.

### Debug/Signal-Tap taps
Re-sourced to the correct stage: `MemWrite_ctrl_o <= m_memwrite` (MEM),
`RegWrite_ctrl_o <= w_regwrite` (WB), `Branch_ctrl_o <= m_branch` (MEM),
`alu_res_o <= ex_alures` (EX), `write_data_o <= wb_data` (WB).

---

## `aux_package.vhd`

- **Updated** the component declarations whose ports changed: `RV32I_CORE`
  (added `BPADDR_i`, `STCNT_o`, `FHCNT_o`), `Ifetch` (new `PCwrite_i/flush_i/
  branch_target_i`), `Idecode` (new WB port), `Execute` (forwarding ports).
- **Added** components for the new entities: `reg_id_ex`, `reg_ex_mem`,
  `reg_mem_wb`, `forwarding_unit`, `stall_unit`, `mult_stage1`, `mult_stage2`.
- `control`, `dmemory`, `PLL` declarations unchanged.

---

# 🔵 New files

## `MULT.vhd` — two-stage 16-bit multiplier

Implements `mul rd, rs1, rs2` → `rd = rs1[15:0] * rs2[15:0]` using four embedded
8-bit multipliers (Fig.6), split across the EX/MEM boundary so neither stage
carries the full 16×16 critical path.

### `mult_stage1` (EX) — lines 14–47
- Inputs: `a_i`, `b_i` (the forwarded ALU operands from EXECUTE).
- Computes the four 9×9 partial products and the middle sum:
  - `P0 = a[7:0]·b[7:0]`, `P1 = a[7:0]·b[15:8]`,
    `P2 = a[15:8]·b[7:0]`, `P3 = a[15:8]·b[15:8]`, all 18-bit.
  - `M_o = P1 + P2`.
- Outputs `{P0_o, M_o, P3_o}` (18-bit each), which are registered into EX/MEM.

### `mult_stage2` (MEM) — lines 60–82
- Inputs: the registered `{P0_i, M_i, P3_i}`.
- Final assembly: `mul_res_o = P0 + (M << 8) + (P3 << 16)` (32-bit).

This is exactly the single-cycle EXECUTE multiply, cut at the `M = P1+P2` point
so that `{P0, M, P3}` cross one pipeline register. Because the product is only
ready at end of MEM (like a load), a `mul`-use dependency is handled by the
interlock + MEM/WB forwarding.

---

## `HAZARD.vhd` — forwarding + interlock

### `forwarding_unit` (combinational) — lines 28–67
- Inputs: `idex_rs1/rs2`, `exmem_rd`, `exmem_regwrite`, `exmem_is_alu`,
  `memwb_rd`, `memwb_regwrite`.
- Output: `fwd_a_o`, `fwd_b_o` (2-bit selects for the EX muxes).
- Rule (per operand), implemented by the `fwd_sel` function:
  - `"01"` (forward **EX/MEM**) if `exmem_regwrite='1'` **and** `exmem_is_alu='1'`
    **and** `exmem_rd ≠ 0` **and** `exmem_rd = rs`;
  - else `"10"` (forward **MEM/WB**) if `memwb_regwrite='1'` and `memwb_rd ≠ 0`
    and `memwb_rd = rs`;
  - else `"00"` (use the ID/EX register value).
- EX/MEM has priority over MEM/WB. The `is_alu` gate prevents forwarding the
  not-yet-ready value of a load or mul sitting in EX/MEM.

### `stall_unit` (combinational interlock) — lines 78–103
- Inputs: `ifid_rs1/rs2` (consumer in ID), `idex_rd`, `idex_memread`,
  `idex_is_mul` (producer in EX).
- Hazard = `(idex_memread='1' OR idex_is_mul='1') AND idex_rd ≠ 0 AND
  (idex_rd = ifid_rs1 OR idex_rd = ifid_rs2)`.
- Outputs on hazard: `stall_o='1'`, `pcwrite_o='0'`, `ifidwrite_o='0'`
  → freeze PC + IF/ID and inject one bubble into ID/EX. This is the only
  hazard full forwarding cannot cover (the 1-cycle load/mul-use).

---

## `PIPE_REGS.vhd` — pipeline boundary registers

Three clocked registers; each latches its bundle on the rising edge, clears to a
bubble on `flush_i`, and clears on `rst_i`. Control travels in shrinking groups:
EX-group `{ALUOp, ALUSrc, UpperIm}`, M-group `{MemRead, MemWrite, Branch, Jal,
Jalr}`, WB-group `{RegWrite, MemtoReg, Link, is_mul}`.
(The IF/ID boundary is realized inside `IFETCH`, so it is not a separate entity.)

### `reg_id_ex` (ID → EX) — lines 14–119
- Data: `rd1, rd2, imm` (32b), `pc, pc4` (PC_WIDTH), `rs1, rs2, rd` (5b).
- Control: full EX/M/WB groups + `is_mul`.
- `flush_i` ← `stall_w OR branch_flush`: on flush it loads a **bubble**
  (all control = 0), used both for the stall bubble and for squashing the
  wrong-path instruction in ID on a taken branch.

### `reg_ex_mem` (EX → MEM) — lines 125–230
- Data: `alu_res`, `brtaken`, `addr_gen` (branch target), `store_data`
  (forwarded rs2), `rd`, `pc`, `pc4`, and the multiplier partials `p0, m, p3`.
- Control: M-group + WB-group + `is_mul`.
- `flush_i` ← `branch_flush` only: squashes the wrong-path instruction in EX
  on a taken branch (the branch itself, sitting at the EX/MEM **output**, still
  commits to WB so a `jal/jalr` link is written).

### `reg_mem_wb` (MEM → WB) — lines 236–265
- Data: `alu_res`, `mul_res`, `dtcm_data`, `rd`, `pc4`.
- Control: WB-group + `is_mul`.
- No `flush` — the instruction reaching MEM/WB always commits.

---

## Verification status
Both benchmarks reproduce the golden `DTCM.h` bit-for-bit (1024 words) under
ModelSim: **test1** (STCNT=16, FHCNT=184) and **test2** (STCNT=200, FHCNT=235).
IPC identity uses flush depth = 3 (branch/jump resolved in stage 4):
`InstrCount = CLKCNT − (STCNT + 4 + 3·FHCNT)`.
