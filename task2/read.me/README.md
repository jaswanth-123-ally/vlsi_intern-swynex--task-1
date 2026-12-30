# Digital Controller — Verilog Simulation (Task 2)

## Overview
This project implements and simulates a small combinational digital controller using Verilog. The output is HIGH only when reset is inactive and enable, `a`, and `b` are all HIGH:

```text
y = (~rst) & enable & a & b
```

`rst` is active-high, so `rst=1` forces the output LOW.

## Repository contents
- `src/digital_controller.v` — synthesizable combinational logic.
- `testbench/digital_controller_tb.v` — applies all 16 legal input combinations and checks each output.
- `data/practice-data.csv` — original supplied 16-row practice data.
- `data/data-dictionary.csv` — original field dictionary.
- `data/validation-template.csv` — original validation template.
- `data/validation-results.csv` — completed normal, missing-input, and constraint-violation results.
- `reports/validation-report.md` — validation details, assumptions, and reproduction steps.
- `evidence/waveform.png` — supplied waveform screenshot.

## Truth table
| rst | enable | a | b | y |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 |

## Run the simulation
From the repository root:

```bash
iverilog -g2012 -o sim src/digital_controller.v testbench/digital_controller_tb.v
vvp sim
```

The testbench creates `dump.vcd` and prints a PASS/FAIL summary. Open the VCD in GTKWave or EPWave to inspect the signals.

## Validation note
The RTL testbench covers all 16 legal 1-bit input combinations. The missing-input and non-binary constraint cases are input-data checks: reject them before applying values to the 1-bit RTL. See `reports/validation-report.md` and `data/validation-results.csv`.

## Assumptions and limitations
- All hardware inputs are one bit wide.
- Reset is active-high.
- The design is combinational and has no clock or sequential state.
- Missing or non-binary CSV values are rejected rather than silently converted.
