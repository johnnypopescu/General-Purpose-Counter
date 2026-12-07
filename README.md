# 10-bit General-Purpose Counter (SystemVerilog)

A configurable general-purpose counter module implemented in SystemVerilog, developed during the **Infineon Digital Circuits, Design & Verification Summer School** (July 2026).

> This project follows the design specification provided by Infineon during the program. It is a personal implementation built while learning the concepts, not an official Infineon deliverable.

## Overview

A general-purpose counter is a common building block in digital systems, used to count events, measure time between events, or generate periodic signals. This module implements a single 10-bit counter core that can be configured, at runtime, to operate in one of several modes:

- **PWM mode** — generates a rectangular wave with configurable frequency and duty cycle
- **Counter mode** — counts edge events on a selectable input until a target value is reached
- **Timer mode** — same as Counter mode, but counting starts only after a selected trigger event, using the clock as the counting source
- **Capture** — an add-on to Counter/Timer mode that snapshots the counter's value whenever a second, independent event occurs

All configuration and status information is exposed through a small memory-mapped register file, accessed via a synchronous, parallel interface.

## Architecture

![General-Purpose Counter architecture](gpc_architecture.png)

The design has four main parts:

- **Register Block** — holds every configuration and status field, and is the only block written/read directly through the external interface (`acc_en_i`, `wr_en_i`, `addr_i`, `wdata_i`, `rdata_o`).
- **Input mux + Synchroniser** — selects one of 16 possible event sources (`input1_i … input15_i`, or a software-triggered source at index 0) and synchronises it to `clk_i` with a flip-flop, since these inputs are asynchronous to the internal clock.
- **Software trigger comparator** — lets firmware/software trigger an event purely through a register write (`sw_trigger`, via the `COMMAND` register), instead of a physical pin.
- **Counter Core** — the actual 10-bit counter and the mode logic (PWM / Counter / Timer / Capture), driven by `input_source` and the configuration coming from the Register Block, producing the final `out_o`.

## Interface

| Port | Width | Direction | Clock domain | Description |
|---|---|---|---|---|
| `clk_i` | 1 | input | — | Target frequency: 40 MHz |
| `rstn_i` | 1 | input | asynchronous | Active-low async reset |
| `acc_en_i` | 1 | input | `clk_i` | Access enable for register transactions |
| `wr_en_i` | 1 | input | `clk_i` | 1 = write, 0 = read |
| `addr_i` | 3 | input | `clk_i` | Register address |
| `wdata_i` | 16 | input | `clk_i` | Write data |
| `rdata_o` | 16 | output | `clk_i` | Read data (available same cycle as `acc_en_i`) |
| `inputx_i` (×15) | 1 each | input | asynchronous | Selectable event sources |
| `out_o` | 1 | output | `clk_i` | Output, synchronous, shape depends on mode |

**Protocol:** synchronous, parallel, register-mapped. For a write, `addr_i`/`wdata_i` are valid the same cycle `acc_en_i` and `wr_en_i` are set; the value lands in the register on the next clock edge. For a read, `addr_i` is valid the same cycle `acc_en_i` is set (`wr_en_i` low); `rdata_o` is available combinationally, in that same cycle.

## Register map

| Address | Register | Access | Purpose |
|---|---|---|---|
| 0 | `CTRL0` | R/W | Enables the module and selects the operating mode (disabled / PWM / Counter / Timer) |
| 1 | `PWM_MODE` | R/W | Duty cycle and frequency selection for PWM mode |
| 2 | `CNT_MODE0` | R/W | Input selection, trigger edge, out-function (pulse/toggle), capture trigger edge |
| 3 | `CNT_MODE1` | R/W | Target value for Counter/Timer mode |
| 4 | `COUNTER_VALUE` | R | Live value of the internal counter |
| 5 | `COMMAND` | W | `Clear` (resets counter) and `SW Trigger` (software event source) |
| 6 | `CAPTURE_VALUE` | R | Captured counter snapshot + `Timer Running` status bit |

Full bit-level field descriptions follow the design specification provided during the program.

## Operation modes, in short

- **PWM:** a two-stage prescaler divides `clk_i` down to the target PWM frequency; a comparator against the duty-cycle register produces the actual waveform. Period = `(limit_f2 + 1) × (limit_f1 + 1) × T_clk`.
- **Counter:** increments on a selected edge (rising / falling / both) of a selected input; reloads to 0 the cycle after it hits the target value.
- **Timer:** identical target-reaching behavior to Counter mode, but counting only *starts* after a trigger event is seen on the selected input — from there it free-runs on the clock, and a new trigger event restarts it.
- **Capture:** layered on top of Counter/Timer mode — an independent edge event on the (synchronised) input source latches the current counter value into `CAPTURE_VALUE`, without affecting `out_o`.
- **Output behavior:** in PWM mode, `out_o` is the PWM waveform itself. In Counter/Timer mode, it's either a single-cycle pulse or a toggling signal when the target value is reached, selected by the `Out function` bit.

## Repository structure

```
rtl/
├── GPCounter.sv       Top-level module (register block, input mux/sync, counter core)
├── RegisterBlock.sv   Memory-mapped register file
├── CounterCore.sv     10-bit counter and PWM / Counter / Timer / Capture logic
└── tb/                SystemVerilog testbenches (RegisterBlock_tb.sv, GPCounter_tb.sv)
```

## Implemented features

Built incrementally during the summer school following the day-by-day schedule below:

- [x] Register block + synchronous interface
- [x] PWM mode
- [x] Counter mode
- [x] Timer mode
- [x] Capture feature
- [x] Top-level integration testbench

## Program schedule (for context)

| Day | Focus |
|---|---|
| 1 | Digital design intro (HW vs SW), synchronous parallel protocol, register block + interface implementation |
| 2 | Testbenches for existing blocks, PWM mode theory + implementation |
| 3 | Testbenches, Counter mode + Timer mode theory + implementation |
| 4 | Top-level integration and tests, digital backend overview (RTL → chip) |

## Acknowledgements

Design specification and architecture proposed by the mentors of the **Infineon Digital Circuits, Design & Verification Summer School**. This repository contains my own RTL implementation written while following that spec.
