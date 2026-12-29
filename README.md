# Task 1 – Specify Logic

## 1. Objective
Implement and document a four-input combinational digital controller and verify its truth table using Verilog simulation.

## 2. Inputs and output
- `rst`: active-HIGH reset input.
- `enable`: active-HIGH enable input.
- `a`: one-bit input A.
- `b`: one-bit input B.
- `y`: one-bit output.

## 3. Boolean expression
`y = (~rst) & enable & a & b`

The output is HIGH only when `rst=0`, `enable=1`, `a=1`, and `b=1`. For every other binary input combination, the output is LOW.

## 4. Truth table
See `truth_table.csv`. Four binary inputs produce `2^4 = 16` possible combinations.

## 5. Clock and reset assumptions
- This implementation is combinational and has no clock input, clock edge, or flip-flop.
- Reset is active-HIGH: when `rst=1`, `y=0`.
- When `rst=0`, the output is the AND of `enable`, `a`, and `b`.
- `enable` is active-HIGH.
- All four inputs are assumed to be known binary values (0 or 1).
- The testbench waits 10 simulation time units after applying each input combination so the combinational output can settle. This is a testbench delay, not a hardware clock.

## 6. Tools and reproduction
1. Open EDA Playground.
2. Select Icarus Verilog.
3. Put `design.sv` in the design pane.
4. Put `testbench.sv` in the testbench pane.
5. Run the simulation.
6. Confirm that 16 rows are printed and that only `RST=0, Enable=1, A=1, B=1` produces `Y=1`.
7. Open EPWave to inspect the generated `dump.vcd` waveform.

## 7. Validation
See `validation_results.csv` for validation cases and expected results.

Important: the 1-bit RTL inputs cannot represent a missing value or integer 2 as ordinary binary values. Missing and out-of-range source-data checks must be performed before values are supplied to this RTL. Do not claim that this circuit detects those invalid data cases.

The observed-result/evidence fields are intentionally marked pending. Replace them with actual simulator observations and screenshots before submission. Do not mark a test as passed without evidence.

## 8. Limitations
- No clocked or sequential behavior is implemented.
- No debounce, timing controller, or state machine is included.
- The design assumes clean, known 1-bit inputs.
- Missing or out-of-range values require external input validation.
- Simulation results do not replace hardware testing.

## 9. Files
- `design.sv`: synthesizable combinational design.
- `testbench.sv`: applies all 16 input combinations and prints results.
- `truth_table.csv`: complete 16-row truth table.
- `validation_results.csv`: validation plan and evidence status.
- `evidence/`: place actual screenshots from EDA Playground and EPWave here.
