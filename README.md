# Five-Stage Pipelined RISC-V Processor

**32-bit RV32I | Verilog RTL | In-order pipeline | FPGA-oriented design**

A modular educational processor implementing the classic five-stage datapath, with data forwarding, load-use interlocks, control-hazard recovery and architectural performance counters.

![Five-stage processor architecture](docs/architecture.svg)

## Architecture

| Stage | Responsibility |
|---|---|
| IF — Instruction fetch | Fetch instruction from ROM using the PC |
| ID — Instruction decode | Decode control signals, generate immediates and read registers |
| EX — Execute | Forward operands, compute ALU results, addresses and branch targets |
| MEM — Memory access | Read data RAM, extend loads and generate byte-enabled stores |
| WB — Writeback | Commit results to the register file |

Pipeline valid bits distinguish real instructions from bubbles. Separate instruction and data memories allow simultaneous fetch and data access under the zero-wait-state interface assumption.

### Hazard management

**Forwarding:** EX/MEM results take priority over MEM/WB results when destination registers match source operands. Register x0 is excluded.

**Load-use interlock:** A dependent instruction following a load holds the PC and IF/ID state for one cycle while inserting a bubble into EX.

**Control hazards:** Taken branches and jumps resolve in EX. The processor redirects the PC and invalidates younger instructions, preventing wrong-path retirement and stores.

## RTL modules

| Module | Function |
|---|---|
| [pipeline.v](rtl/pipeline.v) | Pipeline state and control |
| [decode.v](rtl/decode.v) / [immediate.v](rtl/immediate.v) | Instruction and immediate decoding |
| [alu.v](rtl/alu.v) / [execute.v](rtl/execute.v) | Execution datapath |
| [regfile.v](rtl/regfile.v) | Register file and WB bypass |
| [forward.v](rtl/forward.v) / [hazard.v](rtl/hazard.v) | Data-hazard management |
| [branch.v](rtl/branch.v) | Branch comparisons |
| [load_extend.v](rtl/load_extend.v) / [store_mask.v](rtl/store_mask.v) | Subword memory operations |
| [counters.v](rtl/counters.v) | Performance instrumentation |
| [soc.v](rtl/soc.v) | Harvard memory integration |

## Verification and benchmarks

Requirements: Icarus Verilog, GNU Make and Python 3 for metric reporting.

```bash
git clone https://github.com/Skanda-Mandya-Kumar/Pipeline_Processor.git
cd Pipeline_Processor
make test
```

| Benchmark | Verification objective |
|---|---|
| forward | Dependent arithmetic and forwarding |
| load_use | Load-use bubble and correct dependent result |
| branch | Counted loop and redirect handling |
| flush | Wrong-path store suppression |
| jump | JAL link address |
| subword | Signed and unsigned byte loads |
| illegal / misaligned | Fault handling |
| x0 | Immutable zero register |

Seven self-checking Verilog testbenches cover the datapath and integration. The test runner checks expected register values, fault flags and selected counter thresholds.

## Performance analysis

```bash
bash scripts/test.sh | python3 scripts/cpi.py
```

- **CPI** = active cycles / retired instructions.
- **IPC** = retired instructions / active cycles.
- **Stalls** = load-use bubbles.
- **Flushes** = resolved control redirects.

Counters include pipeline fill and drain overhead; terminating ECALL/EBREAK and faulting instructions are excluded from retirement. No measured performance results are claimed before running the regression.

## FPGA integration

The included Vivado flow targets the Digilent Nexys 4 DDR (Artix-7 XC7A100T). It provides a board wrapper, clock and LED constraints, synthesis, placement, routing and report generation.

```bash
vivado -mode batch -source fpga/build.tcl
```

The LED interface exposes halt, fault and retirement count. Verify board pin assignments, timing and DRC before programming hardware.

## Repository layout

```text
rtl/          Synthesizable Verilog modules
tb/           Self-checking testbenches
benchmarks/   Assembly and machine-code workloads
fpga/         Board wrapper, constraints and Vivado flow
scripts/      Regression and performance analysis
docs/         Architecture, methodology and limitations
```

## Current status

RTL and verification infrastructure are implemented. Simulation, synthesis, timing closure and physical FPGA operation remain unverified. The core assumes combinational memory reads and does not implement caches, privileged execution, CSRs, interrupts or dynamic branch prediction. ECALL and EBREAK stop the educational core.

[Quick start](docs/quickstart.md) · [Hazards](docs/hazards.md) · [Verification](docs/verification.md) · [FPGA](docs/fpga.md) · [Limitations](docs/limitations.md)
