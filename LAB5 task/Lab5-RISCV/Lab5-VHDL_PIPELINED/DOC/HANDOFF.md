# LAB5 RISC-V — Handoff to Omer

**Written 2026-07-27 by Ilay.** Everything below is measured and verified unless marked ⚠️.
Paste this whole file into your Claude session as the starting context.

---

## 1. Where the project stands

| Part | Status |
|---|---|
| **Single-cycle RV32IM** | ✅ complete — ModelSim ×4, Quartus PPA, ISMCE ×4, Signal-Tap ×4 |
| **Pipelined RV32IM** | ✅ complete — ModelSim ×4, Quartus PPA, ISMCE ×4, Signal-Tap ×4 |
| **Report + submission** | ❌ not started — this is the remaining work |

All mandatory Quartus screenshots (Area / Fmax / Power, both designs) are captured.
All four benchmarks match the RARS golden DTCM in **both** ModelSim and ISMCE, on both designs.

---

## 2. Clause-7 tables — ready to paste into the report

### Area
| | Logic elements | Registers | I/O pins | Embedded memory bits | Embedded 9-bit multipliers | PLLs |
|---|---|---|---|---|---|---|
| Single-Cycle RV32IM | 3,087 | 1,279 | 270 | 131,072 | 4 | 1 |
| Pipelined RV32IM | **3,610** | **1,808** | 268 (+252 virtual) | 131,072 | 4 | 1 |

Screenshots: `SC_Area_flow_summary.png`, `pipe_AreaFlow.png`.
⚠️ Quote **3,610** (not 3,609) — that is what `pipe_AreaFlow.png` shows; refits vary ±1 and the table must match the attached image.

### Performance
| | f_max | Critical path — slowest submodule and why | f_MCLK |
|---|---|---|---|
| Single-Cycle | 26.89 MHz | **IFETCH→DMEMORY**, data delay **18.527 ns**. One cycle spans ITCM read → decode → RF read → ALU/mul → DTCM address setup. Path runs register-to-register between the two M9K address registers. | 25 MHz |
| Pipelined | 52.51 MHz | **IDECODE**, data delay **8.015 ns**, `Idecode:ID\|RF_q[17][17] → reg_id_ex:IDEX\|rd1_o[17]` — register-file read into the ID/EX register. | 25 MHz |

Screenshots: `SC_Fmax.png`, `pipe_Fmax.png`. Read the `G0:MCLK|altpll_component|pll|clk[0]` row; ignore `altera_reserved_tck` (JTAG clock, present because of `ENABLE_RUNTIME_MOD=YES`, not Signal-Tap).

**Fmax ×1.95. Critical path 18.527 → 8.015 ns = 2.31× shorter.**
**Why not the ideal ×5:** M9K memories and the 32×32 register file are atomic macros — they cannot be subdivided by adding stages. One stage must always contain a full RF access (~8 ns), and that is the floor. Worth writing up as an architectural observation, not a shortfall.

### Power
| | Total | Static | Dynamic | I/O |
|---|---|---|---|---|
| Single-Cycle | 219.09 mW | 102.19 mW | 22.94 mW | 93.96 mW |
| Pipelined | **241.95 mW** | **102.36 mW** | **28.47 mW** | **111.12 mW** |

Screenshots: `SC_Power_summary.png`, `pipe_POWER.png`.
Both runs report **"Low confidence"** — identical rating for both designs, so the comparison is fair. Cause: the VCD comes from an RTL simulation, so it covers pins 96.8% and registers 31.5% but combinational nodes only 0.1% (post-synthesis LUT names do not exist in RTL). Say this in the report rather than ignoring the flag.

### Summary sentence for the report
> The pipeline costs +17% logic elements, +41% registers and +10% total power, and buys ×1.95 in clock frequency while giving up ~26% in IPC — a net throughput gain of roughly **1.44×**.

---

## 3. ModelSim results (pipeline)

All four tests: **DTCM = RARS golden, 0/1024 mismatches.**

| Test | mul instruction | encoding | mul PC | first mul | CLKCNT | STCNT | FHCNT |
|---|---|---|---|---|---|---|---|
| test1 | `mul t5,t3,t4` | `03DE0F33` | `0x0044` | 2.0 µs (clk 20) | 167 | 16 | 8 |
| test2 | `mul t5,t3,t4` | `03DE0F33` | `0x0044` | 2.0 µs (clk 20) | 1915 | 200 | 100 |
| test3 | `mul t5,t3,t4` | `03DE0F33` | `0x0080` | 112.3 µs (clk 1123) | — | — | — |
| test4 | `mul s5,s3,s4` | `03498AB3` | `0x00E0` | 224.5 µs (clk 2245) | — | — | — |

Zoom windows (ps) for the `mul` screenshots: test1/2 `1700000–2400000`, test3 `112000000–112700000`, test4 `224200000–224900000`.
Products: test1 `1×8=8`; test2/3/4 `1×100=100`. Read operands at the **end** of the clock cycle — forwarding settles mid-cycle and the early value looks wrong.

TB clock = 100 ns period, reset released at 80 ns. So **program length in µs ≈ CLKCNT ÷ 10**.
`CLKCNT_o` free-runs after the program ends — read it at the instant the PC parks, not at the end of the run. test3/test4 have no clean self-loop halt.

---

## 4. ⚠️ THE ONE OPEN TECHNICAL ITEM — the IPC check

Clause 8.c.iii and 8.e.iii both require it and the spec says *"IPC accuracy matters."*

The identity is:
```
IPC = (CLKCNT − (STCNT + 4 + depth·FHCNT)) / CLKCNT = InstructionCounter / CLKCNT
```

For test1 (`CLKCNT=167, STCNT=16, FHCNT=8`):

| depth | InstrCount | IPC |
|---|---|---|
| 3 (textbook) | 123 | 0.736 |
| **2 (likely correct here)** | **131** | **0.784** |

**Why depth is probably 2, not 3:** the generic rule says a branch resolved in stage 4 kills the three instructions in IF, ID and EX. But in this implementation **IF and ID share one physical register** — the synchronous ITCM output register *is* the IF/ID boundary (see the header comment in `IFETCH.VHD`). So only two wrong instructions are in flight on a flush: one at the merged IF/ID boundary and one in EX. The RTL agrees — `flush_w` clears exactly two registers (`reg_id_ex` via `idex_flush_w`, and `reg_ex_mem`) plus redirects the fetch.

**To settle it:** measure the retired-instruction count directly in ModelSim instead of inferring it from the single-cycle cycle count. Count cycles where the WB stage holds a real instruction:
```tcl
when {/tb_rv32i/CORE/w_instr /= 32'h00000000} { set ic [expr {$ic+1}] }
```
Whichever depth reproduces the measured count is the right one for the report.

**Also worth doing on hardware:** capture the counters at the *first* arrival at the end-of-program address rather than in the idle loop. For test1 the program parks at PC `0x0070`, so set `BPADDR_i = 0x70 ÷ 4 = 28 = 0x1C` → **SW4, SW3, SW2**. The existing `pipe_testN_finalresults.png` shots were taken in the idle loop, where `CLKCNT_o` had run on to 1802 and `FHCNT_o` to 41 — those are not completion values. (`STCNT_o = 16` in that capture does match ModelSim exactly, so the stall counter is confirmed good.)

**Report angle either way:** the merged IF/ID boundary reduces the branch penalty from 3 to 2 — a genuine advantage of this implementation over the canonical Figure 7 pipeline.

---

## 5. Gotchas that cost real time — read before touching the board

### Reset polarity differs between the two designs
- **Single-cycle:** `rst_i` = SW[0] (`PIN_AB28`), **active-high**. SW0 up = reset.
- **Pipeline:** `rst_i` = **KEY0** (`PIN_M23`) per Figure 8, because SW0 is now needed for `BPADDR_i[0]`. KEY0 idles HIGH but the core resets on HIGH, so `RV32I_CORE.vhd` has a polarity adapter:
```vhdl
G_RSTPOL:
if (MODELSIM = 0) generate
    rst_w <= NOT rst_i;   -- FPGA : KEY0 is active-low
else generate
    rst_w <= rst_i;       -- ModelSim : testbench drives active-high
end generate;
```
**On the board the core RUNS when KEY0 is released and RESETS when pressed** — opposite of the single-cycle. All 8 internal reset consumers use `rst_w`.

### Virtual pins are mandatory, not an optimisation
Without them the Fitter fails with 143 errors: 520 pins "fit" numerically but only ~520 of the 529 balls support *output*, and banks 2/3/4/7/8 each overflow by one. `LAB5_PIPE.qsf` marks the 13 legacy single-cycle observation ports as `VIRTUAL_PIN ON` (252 bits). The Figure-8 taps stay real pins. Virtual pins are a Quartus-only concept — the testbench is unaffected.

### `BPADDR_i` is WORD granularity — switch value = PC ÷ 4
Compared against `pc_if(9 DOWNTO 2)`. Getting this wrong wastes a full compile.

| Test | mul PC | switch value | switches UP |
|---|---|---|---|
| test1, test2 | `0x0044` | 17 = `11h` | SW4, SW0 |
| test3 | `0x0080` | 32 = `20h` | SW5 |
| test4 | `0x00E0` | 56 = `38h` | SW5, SW4, SW3 |

### Signal-Tap recipe
- **The sample clock MUST be set** or it silently never triggers: `PLL:\G0:MCLK|altpll:altpll_component|_clk0`. Depth 2048, trigger position **Center**.
- **Node Finder: use `Signal Tap: pre-synthesis` + wildcards** (`*pc_o*`, `*instruction_o*`, `*CNT_o*`, `*flush*`). Post-fitting finds nothing by RTL name — output pins become `…~output` and internal wires get absorbed into LUTs. `stall_w` is only reachable as `stall_unit:HAZ|stall_o`.
- `STRIGGER_o` must be on the **trigger** bus as well as the data bus; set its Trigger Condition to **Rising Edge** (runtime-reconfigurable, no recompile needed).
- **Arm first** (Run Analysis → "Waiting for trigger"), **then** press/release KEY0. The program completes in ~200 µs, so resetting before arming means the PC never revisits the breakpoint.
- **Never quote PPA from a Signal-Tap-ON compile** — the instance alone costs ~8,788 LEs and ~1,480,704 memory bits. This mistake already forced one full redo on the single-cycle.

### ISMCE
`init_file` is only the power-up default; runtime-loading a different test races the free-running core and corrupts memory. **Reliable method: recompile the `.sof` per test with that test's `init_file`, reprogram, run.** Also: ISMCE does not auto-refresh — click *Read Data from In-System Memory* every time.

### Build conventions
- **VHDL-2008 required** (`12x"..."` literals, `PROCESS(all)`). `vcom -2008`. The ModelSim GUI defaults to 2002 — set **all** files to 1076-2008 (it is a per-file property) or just use the `.do` scripts. Run a script with `do SIM/x.do`, not `run`.
- **`G_MODELSIM`** in `cond_compilation_package.vhd`: `1` = ModelSim (bypasses PLL), `0` = Quartus/FPGA. Flip per tool. **It is currently `0`.**
- **`init_file` paths are hardcoded absolute** in `IFETCH.VHD` (ITCM.hex) and `DMEMORY.VHD` (DTCM.hex) — re-point **both** to `Benchmark_App/testN/RV32IM/man_compiled/bin/M9K-intel/` for each run. They currently point at Ilay's machine (`C:\Users\ilay2\...`), so expect to re-point them all.

---

## 6. Hardware ↔ simulation correlation (strong report material)

In the test4 Signal-Tap capture at sample 0: `IFpc_o = 00E0h`, `IFinstruction_o = 03498AB3h`, and `mclk_cnt_q = 08C4h = 2244`. ModelSim predicted the first `mul` at CLKCNT **2245** — agreement within one cycle. The instruction then walks IF(0) → EX(+1) → MEM(+2) → WB(+3) exactly as simulated.

Note: `IDinstruction_o` is always identical to `IFinstruction_o`. Not a bug — the merged IF/ID boundary described in §4. Expect the grader to ask.

---

## 7. Files added/changed this session

**New**
- `LAB5_PIPE.qpf` / `LAB5_PIPE.qsf` / `SDC1.sdc` — pipeline Quartus project, mirrors the single-cycle project so the PPA comparison is apples-to-apples
- `SIM/RV32I_pipe.do` — grouped/coloured wave layout (TOP, PIPELINE FLOW, HAZARD+FORWARD, per-stage groups)
- `SIM/dump_vcd.do` — writes `PIPE_power.vcd` for PowerPlay
- `SIM/run_test3.do`, `SIM/run_test4.do`
- `Quartos + Modelsim images/` — all pipeline screenshots

**Changed for Figure-7/8 fidelity**
- `RV32I_CORE.vhd` — Figure-8 per-stage taps (`IFpc_o`…`WBinstruction_o`), `STRIGGER_o`, `CLKCNT_o` rename, shadow instruction pipeline for the taps, `G_RSTPOL` reset adapter
- `HAZARD.vhd` — `stall_unit` rewritten to check all three in-flight destinations (ID/EX, EX/MEM, MEM/WB) as drawn in Figure 7
- `IFETCH.VHD` — added `IFIDwrite_i` (the Figure-7 IF/ID enable)
- `aux_package.vhd` — component declarations mirrored for all of the above

⚠️ **`output_files/` is gitignored**, so `LAB5_PIPE.sof` is **not** in the repo — regenerate it by recompiling. The `.stp` files were force-added because they encode a lot of manual node selection.

---

## 8. What is left to do

1. **Settle the IPC check** — see §4. This is the only open technical question.
2. **Write `Report_lab5.pdf`** per clause 9:
   - a. Top-level block diagram
   - b. RTL Viewer results (`pipe_RTL_Viewer.png`, `RV32I_CORE_SC.png`)
   - c. The three clause-7 tables **with their Quartus screenshots** (all captured — see §2)
   - d. Short description of each HDL source file (`DOC/DUT_changes_single_to_pipeline.md` is a good starting point)
   - e. Numbered figures/tables, captions **below** the image or table, page numbers
   - f. Waveform analysis for test1–test4
3. **Write `DOC/Readme.txt`** — describe the contents of each folder and subfolder.
4. **Build the submission tree** — exactly these five directories, nothing extra:
```
DUT/      RV32IM_sc/  RV32IM_pipeline/     design VHDL only, no testbench
TB/       RV32IM_sc/tb_RV32IM_sc.vhd
          RV32IM_pipeline/tb_RV32IM_pipeline.vhd
SIM/      RV32IM_sc/  RV32IM_pipeline/     the .do files
DOC/      Readme.txt + Report_lab5.pdf
Quartus/  RV32IM_sc/  RV32IM_pipeline/     .stp + .sdc + .sof only
```
   - The testbenches must be **renamed** — both are currently `tb_RV32I.vhd`.
   - ZIP named `id1_id2.zip` with **id1 < id2**, uploaded to Moodle **only** by the student with id1. The spec says violations disqualify the submission.
   - ⚠️ The spec text says "six subdirectories" but Table 1 lists only five — check page 11 of the PDF visually before submitting.
5. **Optional:** ModelSim full-wave screenshots for test3/test4 (test1 and test2 exist; the single-cycle set has full+zoom for all four, so there is a visible asymmetry).
