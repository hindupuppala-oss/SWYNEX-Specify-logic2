# Task 02: Write Verilog (synthetic practice data)

## Files
- `controller.v`: synthesizable module (the deliverable)
- `tb_controller.v`: self-checking testbench, simulation only
- `inputs/`: unchanged copies of the supplied CSV files
- `validation-results.csv`: validation record
- `evidence/sim-screenshot.jpg`: screenshot of the simulation output

## Workflow
`inputs/practice-data.csv` (16 rows) -> derived equation -> `controller.v` -> testbench -> simulation output

Derived equation: `y = ~reset & enable & input_a & input_b`. Only row T08 gives 1.

No preceding task output was available, so the baseline was reconstructed from the supplied data.

## Run (Icarus Verilog), from this folder
    iverilog -g2012 -Wall -o sim.out tb_controller.v controller.v
    vvp sim.out | tee sim.log

On EDA Playground: paste `controller.v` into the design pane and `tb_controller.v` into the testbench pane, upload `practice-data.csv`, and select Icarus Verilog.

Optional synthesis check (Yosys):

    yosys -p "read_verilog controller.v; synth -top controller; stat"

## Results
Run on EDA Playground with Icarus Verilog, options `-Wall -g2012`: rows=16, failures=0. V1, V2 and V3 passed. The screenshot shows rows T08 to T16, V1 to V3 and the totals. All input data is synthetic.

## Assumptions
- reset is active high and forces the output to 0.
- The design is combinational because the data has no clock or sequence.
- Constraint: every input must be driven to 0 or 1.
- A missing CSV value is reported as an error and never replaced.

## Limitations
- x and z checks are simulation behavior; real hardware has no x value.
- An x or z input does not always give x: any input that forces 0 still gives y=0.
- No timing, area or hardware verification.
- Synthesis has not been run.
