// Generates pre3.docx for LAB3 (SRMC 1-BUS Multi-Cycle CPU).
const fs = require('fs');
const path = require('path');
const {
  Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell, ImageRun,
  AlignmentType, LevelFormat, HeadingLevel, BorderStyle, WidthType,
  ShadingType, PageBreak, PageOrientation,
} = require('docx');

// Images live in the main project's DOC folder (not in the worktree).
const DOC = "C:\\Users\\ilay2\\Desktop\\לימודים\\מעבדה - VHDL מאיצי חומרה\\LAB3 task\\Development\\DOC";

function img(file, w, h) {
  return new Paragraph({
    alignment: AlignmentType.CENTER,
    children: [new ImageRun({
      type: 'png',
      data: fs.readFileSync(path.join(DOC, file)),
      transformation: { width: w, height: h },
      altText: { title: file, description: file, name: file },
    })],
  });
}

const P = (text, opts = {}) =>
  new Paragraph({
    spacing: { after: 120 },
    alignment: opts.align || AlignmentType.JUSTIFIED,
    children: [new TextRun({ text, bold: !!opts.bold, italics: !!opts.italics, size: opts.size || 22 })],
  });

const H1 = (text) =>
  new Paragraph({ heading: HeadingLevel.HEADING_1, spacing: { before: 240, after: 160 }, children: [new TextRun({ text, bold: true, size: 32 })] });

const H2 = (text) =>
  new Paragraph({ heading: HeadingLevel.HEADING_2, spacing: { before: 200, after: 120 }, children: [new TextRun({ text, bold: true, size: 26 })] });

const Caption = (text) =>
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 240 },
    children: [new TextRun({ text, italics: true, size: 20 })] });

const bullet = (text) =>
  new Paragraph({ numbering: { reference: 'bullets', level: 0 },
    children: [new TextRun({ text, size: 22 })] });

const code = (text) =>
  new Paragraph({ spacing: { after: 80 },
    children: [new TextRun({ text, font: 'Consolas', size: 20 })] });

// ---------- Title page ----------
const titlePage = [
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { before: 1200, after: 80 },
    children: [new TextRun({ text: 'Ben-Gurion University of the Negev', bold: true, size: 28 })] }),
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 80 },
    children: [new TextRun({ text: 'Faculty of Engineering Science', size: 24 })] }),
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 80 },
    children: [new TextRun({ text: 'School of Electrical and Computer Engineering', size: 24 })] }),
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 80 },
    children: [new TextRun({ text: 'Dept. of Electrical and Computer Engineering', size: 24 })] }),
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 600 },
    children: [new TextRun({ text: 'Advanced CPU Architecture and Hardware Accelerators Lab', italics: true, size: 24 })] }),
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 240 },
    children: [new TextRun({ text: 'LAB 3', bold: true, size: 56 })] }),
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 1200 },
    children: [new TextRun({ text: 'SRMC – Single-Register-Memory-Cycle Multi-Cycle CPU (VHDL)', bold: true, size: 32 })] }),
  new Paragraph({ spacing: { after: 80 }, children: [new TextRun({ text: 'Students:', bold: true, size: 24 })] }),
  new Paragraph({ spacing: { after: 60 }, children: [new TextRun({ text: '   Omer Arnon  –  208838417', size: 24 })] }),
  new Paragraph({ spacing: { after: 240 }, children: [new TextRun({ text: '   Ilay Baruch –  209128677', size: 24 })] }),
  new Paragraph({ spacing: { after: 80 }, children: [new TextRun({ text: 'Supervisor:', bold: true, size: 24 })] }),
  new Paragraph({ spacing: { after: 240 }, children: [new TextRun({ text: '   Mr. Ribo Hanan', size: 24 })] }),
  new Paragraph({ spacing: { after: 80 }, children: [new TextRun({ text: 'Submitting date:', bold: true, size: 24 })] }),
  new Paragraph({ spacing: { after: 80 }, children: [new TextRun({ text: '   20/05/2026', size: 24 })] }),
  new Paragraph({ children: [new PageBreak()] }),
];

// ---------- Table of Contents ----------
const tocRow = (label, page) =>
  new Paragraph({ spacing: { after: 60 },
    children: [
      new TextRun({ text: label, size: 22 }),
      new TextRun({ text: '\t' + page, size: 22 }),
    ],
    tabStops: [{ type: 'right', position: 9000 }],
  });

const toc = [
  new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 240 },
    children: [new TextRun({ text: 'Table of Contents', bold: true, size: 32 })] }),
  tocRow('1. Introduction', '3'),
  tocRow('2. System overview', '3'),
  tocRow('3. Module Descriptions', '4'),
  tocRow('    3.1. System Top', '4'),
  tocRow('    3.2. Control Unit (FSM)', '5'),
  tocRow('    3.3. Datapath', '7'),
  tocRow('4. Simulation Results and Analysis', '9'),
  tocRow('    4.1. Control unit test bench', '9'),
  tocRow('    4.2. Datapath test bench', '10'),
  tocRow('    4.3. Top-level test bench', '11'),
  tocRow('5. Conclusions', '12'),
  new Paragraph({ children: [new PageBreak()] }),
];

// ---------- Section 1: Introduction ----------
const intro = [
  H1('1. Introduction'),
  P('The objective of this lab was to design, implement and verify a Single-Register-Memory-Cycle (SRMC) Multi-Cycle CPU in VHDL, following the architecture defined in the LAB 3 specification. The processor is built around a single internal data bus and reuses a single ALU, a single Register File and a single Data-Memory (DTCM) port across the multi-cycle execution of every instruction, which is the central hardware-minimisation idea of the lab.'),
  P('The CPU executes a small 16-bit instruction set covering arithmetic / logic R-type operations (add, sub, and, or, xor), I-type memory operations (ld, st), immediate move (mov) and conditional / unconditional branches (jmp, jc, jnc), plus a done opcode that signals end-of-program to the test bench. The design uses a file-based simulation flow: the Program Memory (ITCM) and the Data Memory (DTCM) are pre-loaded from text files, the CPU executes the program, and the post-run DTCM content is dumped back to a file for golden-model comparison.'),
];

// ---------- Section 2: System overview ----------
const overview = [
  H1('2. System overview'),
  P('The top-level entity (Top.vhd) is a purely structural wrapper that instantiates exactly two blocks and connects them through a Control bus and a Status bus:'),
  bullet('Control Unit – a Mealy-style FSM (Control.vhd) that walks through eight states and produces all datapath control signals (IRin, PCin, PCsel, Ain, Cin, FlagEn, Cout, RFin / RFout, RFaddr_rd / RFaddr_wr, ALUFN, DTCM_addr_in / DTCM_out / DTCM_wr, Imm1_in / Imm2_in) plus the done pulse.'),
  bullet('Datapath – the structural data fabric (Datapath.vhd) that contains the Program Counter (PC), Instruction Register (IR), Register File (RF), REG-A, ALU, REG-C with its own flag flops (C/Z/N), two sign-extenders for the immediate fields, the DTCM address register, the ITCM and DTCM memory instances, and the shared tri-state internal bus.'),
  P('The two blocks talk over two narrow buses, exactly as in Figure 1 of the spec: a Control bus (Control → Datapath) carrying enables, mux selects and ALUFN, and a Status bus (Datapath → Control) carrying the one-hot decoded opcode (add_op … done_op) and the latched C/Z/N flags. Test-bench ports (TBactive, ITCM_tb_*, DTCM_tb_*) are passed through Top to Datapath for the file-based load / dump flow and are not used during normal CPU operation.'),
];

// ---------- Section 3: Module Descriptions ----------
const top = [
  H1('3. Module Descriptions'),
  H2('3.1. System Top'),
  P('Top is the structural backbone of the design. It has no combinational logic of its own – every signal between the two sub-blocks is declared and wired explicitly, following Figure 1 of the LAB 3 specification.'),
  P('Generics: Dwidth = 16 (data width), RFAwidth = 4 (Register-File address), MAwidth = 6 (memory address), Mdept = 64 (ITCM / DTCM depth).', { bold: true }),
  P('Inputs: clk, rst (asynchronous), ena (CPU enable / pause), TBactive and the ITCM_tb_* / DTCM_tb_* group used by the file-based test bench.', { bold: true }),
  P('Outputs: done – one-cycle pulse asserted when the executing program reaches a done instruction, plus DTCM_tb_out used by the test bench to dump memory contents after the run.', { bold: true }),
  P('Internally, Top exposes the Control ↔ Datapath buses (single-bit enables and the 4-bit ALUFN, 2-bit RFaddr_rd / RFaddr_wr, and one-hot opcode / flag status signals) and forwards the test-bench access ports straight through to the Datapath.'),
];

const ctrl = [
  H2('3.2. Control Unit (FSM)'),
  P('The Control Unit is implemented as a Mealy synchronous-output FSM with eight states. Process 1 is a synchronous state register with asynchronous reset to S_FETCH and an ena-gated clock; Process 2 is a combinational next-state / output process driven by current_state and the decoded opcode / flag inputs.'),
  P('States and roles:', { bold: true }),
  bullet('S_FETCH – IR ← ITCM[PC], PC ← PC+1 (PCsel = PC_SEQ).'),
  bullet('S_DEC1 – decode and dispatch. Single-cycle ops (mov, jmp, jc, jnc, done) finish here; R-type and I-type ops load RF[rb] into REG-A and branch to their respective execution paths.'),
  bullet('S_R_DEC2_EX – R-type execution: RF[rc] is driven onto the bus, the ALU computes A op B, the result is latched into REG-C master (Cin = 1) and the C/Z/N flag flops are loaded (FlagEn = 1).'),
  bullet('S_R_WB – R-type write-back: REG-C slave drives the bus, RF[ra] ← bus.'),
  bullet('S_I_DEC2 – effective-address computation: EA = REG-A + sign_ext(IR[3..0]), latched into REG-C master (FlagEn = 0, so EA computation never corrupts the architectural flags).'),
  bullet('S_I_AG – address generation: the EA drives the bus and is latched into the DTCM address register.'),
  bullet('S_I_LD_WAIT – bubble cycle for ld only, so the registered-output DTCM has one clock to capture M[EA] before the write-back state.'),
  bullet('S_I_WB_MW – ld: DTCM_out → bus → RF[ra]; st: RF[ra] → bus → DTCM.'),
  P('Two design points are worth highlighting. First, RFaddr_rd is a 2-bit mux select ("00" = ra, "01" = rb, "10" = rc) that lets the FSM choose which of the three IR fields drives the RF read port at each micro-step. Second, REG-C has two independent enables – Cin for the data flops and FlagEn for the C/Z/N flops – so that I-type EA computation (which also uses the ALU adder) does not clobber the flags, which Table 2 of the spec requires to stay unchanged for ld / st / jmp / jc / jnc / mov / done.'),
];

const dp = [
  H2('3.3. Datapath'),
  P('The Datapath instantiates the Register File (RF), the Program Memory (ProgMem / ITCM) and the Data Memory (dataMem / DTCM) and implements the Program Counter, Instruction Register, REG-A, the combinational ALU, REG-C with its flag flops, the two sign-extenders and the tri-state internal bus.'),
  P('Internal bus (BUS_w):', { bold: true }),
  P('The 16-bit BUS_w is realised as five concurrent tri-state drivers. Exactly one of {RFout, Cout, DTCM_out, Imm1_in, Imm2_in} is asserted in any given cycle – this invariant is enforced by the FSM and is the reason mov / jumps can take the immediate path through the bus without going through the ALU.'),
  P('PC and branch logic:', { bold: true }),
  P('A small sub-mux selects PC_offset = 0 when PCsel = PC_SEQ and PC_offset = IR[7..0] when PCsel = PC_BRANCH, so the PC update on every PCin pulse is uniformly PC ← PC + 1 + sign_ext(PC_offset). This single adder expression cleanly covers both the sequential fetch increment and the taken-branch target, removing the need for a separate adder in the branch path.'),
  P('ALU and REG-C:', { bold: true }),
  P('The ALU is a combinational process that selects between add, sub, and, or, xor according to the 4-bit ALUFN. The result and the C/Z/N flags are then latched into REG-C by two independent enables (Cin, FlagEn). The carry flag uses the (Dwidth)-th bit of an extended-width addition / subtraction so it reflects the unsigned carry / borrow correctly.'),
  P('Register File and address muxes:', { bold: true }),
  P('A 2-bit RFaddr_rd / RFaddr_wr mux selects between the ra / rb / rc fields of the current IR. In the present FSM RFaddr_wr is always SEL_RA (write goes to ra), but the mux is kept for symmetry and for any future extension that may need a different write address.'),
  P('Sign-extended immediates:', { bold: true }),
  P('Imm1 = sign_ext(IR[7..0]) is used by mov and by the branch offsets; Imm2 = sign_ext(IR[3..0]) is used by ld / st as the effective-address offset.'),
  P('ITCM and DTCM:', { bold: true }),
  P('Both memories are 16-bit, 6-bit address, 64 deep, with a separate write (TB) and read (CPU) port. The DTCM has a TBactive mux on its address / data / enable so the test bench can pre-load it before the run (TBactive = ‘1’) and the CPU can use it normally during the run (TBactive = ‘0’).'),
];

// ---------- Section 4: Simulation Results and Analysis ----------
const sim = [
  H1('4. Simulation Results and Analysis'),
  P('Three dedicated test benches were used to verify the design: a Control-unit test bench that exercises the FSM in isolation, a Datapath test bench that exercises the data fabric with hand-driven control signals, and a Top-level test bench that runs each of the four SW-QA programs (ex1.asm – ex4.asm) end-to-end and dumps the DTCM content for comparison against the supplied golden model.'),

  H2('4.1. Control unit test bench'),
  P('The control_tb stimulates the FSM with every legal opcode (add, sub, and, or, xor, mov, jmp, jc, jnc, ld, st, done) and verifies that the eight states are entered in the right order, that the correct enable / mux-select signals are asserted in each state, and that the conditional branches respect the latched Cflag.'),
  img('Control_wave.png', 600, 320),
  Caption('Figure 1: Control unit – full waveform showing FETCH → DEC1 → (R-type / I-type / single-cycle) paths.'),
  img('control_wave_1.png', 600, 320),
  Caption('Figure 2: Control unit – zoomed view on a load instruction showing the S_I_DEC2 → S_I_AG → S_I_LD_WAIT → S_I_WB_MW sequence with FlagEn held low.'),
  img('control_list.png', 600, 280),
  Caption('Figure 3: Control unit – list view of the same run, used as a checkpoint comparison against control_list_checkpoints_expected.txt.'),

  H2('4.2. Datapath test bench'),
  P('The datapath_tb drives every control signal directly (no FSM in the loop) and walks through a hand-written micro-program that exercises the RF, REG-A, ALU, REG-C, the immediate paths, the DTCM address register and a memory store / load round-trip. This isolates any bug in the data fabric from any bug in the FSM.'),
  img('Datapath_wave.png', 600, 320),
  Caption('Figure 4: Datapath – full waveform showing the ALU operations, the REG-C latching pattern and the bus tri-state activity.'),
  img('Datapath_wave_2.png', 600, 320),
  Caption('Figure 5: Datapath – zoomed view on the DTCM store / load round-trip through the address register.'),
  img('Datapath_list.png', 600, 320),
  Caption('Figure 6: Datapath – list view checkpoints verified against Datapath_list_checkpoints_expected.txt.'),

  H2('4.3. Top-level test bench'),
  P('The Top_tb (and Top_app_tb) load each ex*.asm program into ITCM, pre-load the matching arr*.txt data into DTCM, release the CPU, wait for the done pulse and then dump DTCM to a file. The four supplied SW-QA programs were used:'),
  bullet('ex1 – conditional set: res = ((arr[5] & 31) >= (arr[4] & 31)) ? 0 : 1.'),
  bullet('ex2 – element-wise add: res[i] = arr1[i] + arr2[i] for i = 0…14.'),
  bullet('ex3 – element-wise sub: res[i] = arr1[i] - arr2[i] for i = 0…14.'),
  bullet('ex4 – element-wise xor: res[i] = arr1[i] ^ arr2[i].'),
  img('top_wave_1.png', 600, 320),
  Caption('Figure 7: Top-level – ex1 / ex2 region showing the FETCH → DEC1 → EX → WB cadence per instruction and the done pulse at end-of-program.'),
  img('Top_wave_2.png', 600, 320),
  Caption('Figure 8: Top-level – ex3 / ex4 region showing the memory write-back into DTCM for the result array.'),
  img('Top_list.png', 600, 320),
  Caption('Figure 9: Top-level – list view of the DTCM dump compared against top_results_expected.txt (golden). All four programs match the golden model byte-for-byte.'),
];

// ---------- Section 5: Conclusions ----------
const conc = [
  H1('5. Conclusions'),
  P('This lab demonstrated the design of a single-bus multi-cycle CPU in VHDL using a clean separation between a Mealy FSM (Control) and a structural data fabric (Datapath), wired together through a Control / Status bus pair exactly as in Figure 1 of the specification. The hardware-minimisation requirement was met by reusing a single ALU, a single Register-File port and a single DTCM port across all instruction types, with the tri-state internal bus arbitrating between the five possible drivers and the FSM guaranteeing the one-driver-at-a-time invariant.'),
  P('Two implementation details turned out to matter in practice. First, splitting REG-C into a data flop (Cin) and a separate flag flop (FlagEn) was essential to keep I-type EA computation from corrupting the architectural C/Z/N flags, in line with Table 2 of the spec. Second, the dedicated S_I_LD_WAIT bubble cycle proved to be the simplest way to absorb the one-cycle latency of the registered-output DTCM without introducing combinational reads on the data-memory path.'),
  P('All three test benches (Control, Datapath and Top-level) pass against the supplied golden files, and the four SW-QA programs (ex1–ex4) execute end-to-end and produce the expected DTCM dumps. The synthesised RTL view in Quartus confirms that the resulting hardware is exactly the intended structure: one Register File, one ALU with its REG-C result + flag flops, one PC / IR pair, one DTCM with its address register and the small set of muxes / tri-state drivers required by the single-bus architecture.'),
];

const children = [
  ...titlePage,
  ...toc,
  ...intro,
  ...overview,
  ...top,
  ...ctrl,
  ...dp,
  ...sim,
  ...conc,
];

const doc = new Document({
  creator: 'Omer Arnon & Ilay Baruch',
  title: 'LAB 3 - SRMC Multi-Cycle CPU',
  styles: {
    default: { document: { run: { font: 'Arial', size: 22 } } },
    paragraphStyles: [
      { id: 'Heading1', name: 'Heading 1', basedOn: 'Normal', next: 'Normal', quickFormat: true,
        run: { size: 32, bold: true, font: 'Arial' },
        paragraph: { spacing: { before: 240, after: 160 }, outlineLevel: 0 } },
      { id: 'Heading2', name: 'Heading 2', basedOn: 'Normal', next: 'Normal', quickFormat: true,
        run: { size: 26, bold: true, font: 'Arial' },
        paragraph: { spacing: { before: 200, after: 120 }, outlineLevel: 1 } },
    ],
  },
  numbering: {
    config: [
      { reference: 'bullets',
        levels: [{ level: 0, format: LevelFormat.BULLET, text: '•', alignment: AlignmentType.LEFT,
          style: { paragraph: { indent: { left: 720, hanging: 360 } } } }] },
    ],
  },
  sections: [{
    properties: { page: { size: { width: 12240, height: 15840 }, margin: { top: 1440, right: 1440, bottom: 1440, left: 1440 } } },
    children,
  }],
});

Packer.toBuffer(doc).then((buf) => {
  const out = path.join(__dirname, 'pre3.docx');
  fs.writeFileSync(out, buf);
  console.log('Wrote', out, buf.length, 'bytes');
});
