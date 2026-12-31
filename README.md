# SWYNEX-Write-Verilog
# SWYNEX Task 02 – Digital Controller

## 1. Project Overview

This project implements a simulated digital controller using Verilog HDL as part of the SWYNEX VLSI Design Internship.

The controller uses four binary input signals to generate a single output based on a specified Boolean expression.

The project focuses on digital logic implementation, simulation, and functional validation using synthetic practice data supplied by SWYNEX.

## 2. Objective

- Implement a small synthesizable digital logic module using Verilog.
- Convert the specified Boolean expression into Verilog code.
- Verify the design using a testbench.
- Compare expected and observed simulation results.
- Document assumptions, design decisions, and limitations.

## 3. Input Dataset

The project uses the original `practice-data.csv` file supplied in the SWYNEX assignment.

The dataset contains 16 synthetic test cases.

| Field | Description |
|---|---|
| case_id | Unique test case identifier |
| reset | Reset input |
| enable | Controller enable signal |
| input_a | First digital input |
| input_b | Second digital input |
| expected_output | Expected controller output |

The original dataset is preserved without modification.

## 4. Boolean Expression

The digital controller is implemented using the following Boolean expression:

**Y = (~reset) & enable & input_a & input_b**

The output becomes HIGH (1) only when:

- Reset is LOW (0).
- Enable is HIGH (1).
- Input A is HIGH (1).
- Input B is HIGH (1).

For all other input combinations, the output remains LOW (0).

## 5. Design Implementation

The controller is implemented using Verilog HDL.

A continuous assignment statement is used to implement the Boolean expression.

The design is combinational, meaning the output depends directly on the current input values without requiring a clock signal.

**Source file:** `src/design.v`

## 6. Simulation Environment

The following tools are used:

| Tool | Purpose |
|---|---|
| EDA Playground | Online simulation environment |
| Icarus Verilog | Verilog simulator |
| Verilog HDL | Hardware description language |

The testbench applies input combinations to the digital controller and observes its output.

## 7. Validation

The design is validated using test cases selected from the supplied practice dataset.

| Test ID | Test Description | Expected | Observed | Result |
|---|---|---|---|---|
| T01 | All inputs LOW | 0 | 0 | PASS |
| T08 | All operating conditions satisfied | 1 | 1 | PASS |
| T16 | Reset asserted | 0 | 0 | PASS |

The observed results are compared against the expected outputs from the supplied dataset.

Simulation screenshots are available in the `evidence/` directory.

## 8. Assumptions and Design Decisions

### Assumptions
1. All input signals are binary.
2. Reset is active HIGH, meaning reset = 1 forces the output LOW.
3. The controller operates using combinational logic.
4. The supplied practice dataset represents the expected functional behaviour.

### Design Decisions
1. Verilog HDL is used for implementation.
2. Continuous assignment is used to describe the Boolean logic.
3. A separate testbench is used for functional verification.
4. Icarus Verilog is used to simulate the design.

## 9. Limitations

1. The project is simulation-based and does not involve physical FPGA or ASIC hardware.
2. The controller implements only the specified Boolean logic.
3. Clock-based and sequential operations are not included.
4. The validation demonstrates selected test cases rather than physical hardware behaviour.

## 10. Original-to-Output Workflow

The project follows this workflow:

1. Obtain the original practice dataset from SWYNEX.
2. Identify the input signals and expected outputs.
3. Derive the required Boolean expression.
4. Implement the logic using Verilog HDL.
5. Develop a testbench to apply input combinations.
6. Run the simulation using Icarus Verilog.
7. Compare observed outputs with expected results.
8. Record validation results and capture simulation evidence.
9. 
## 12. Conclusion

The project demonstrates the implementation and simulation of a basic digital controller using Verilog HDL.

The design translates a Boolean expression into synthesizable combinational logic and uses simulation-based validation to verify its functional behaviour against the supplied synthetic practice data.
