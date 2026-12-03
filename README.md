# Electronic Design Automation Assignments

This repository contains Verilog/SystemVerilog implementations and Synopsys EDA flow outputs for Assignment 2 and Assignment 3 in the Electronic Design Automation (EDA) course.

The work uses simulation, synthesis, timing analysis, power analysis, and clock-domain crossing concepts. The generated logs, waveforms, synthesized netlists, simulation databases, and revision directories are included with the source files.

## Repository Structure

- [Assignment 2](Athar_Ashraf_ETCE_27/Assignment_2/) - RTL design, synthesis, timing, power, and testbench work for:
  - 4-bit barrel shifter
  - 4-input priority arbiter
  - Glitch-free clock gating circuit
  - 8-bit register controller
- [Assignment 3](Athar_Ashraf_ETCE_27/Assignment_3/) - Clock-domain crossing and CDC verification work for:
  - Pulse-swallowing demonstration
  - Request/acknowledge handshake mechanism
- [Assignment-2.pdf](Assignment-2.pdf) - Original Assignment 2 problem statement
- [Assignment 3.pdf](Assignment%203.pdf) - Original Assignment 3 problem statement

## Assignment 2

### 4-bit Barrel Shifter

Located in `Assignment_2/barrel_shifter/`, this design supports logical left shift, logical right shift, rotate left, and rotate right operations. Shift amounts range from 0 to 3 positions.

Key files:

- `barrel_shifter_4bit.v` - RTL implementation
- `tb_barrel_shifter_4bit.v` - Testbench
- `barrel_dc.tcl` - Design Compiler synthesis script
- `timing.log` and `area.log` - Analysis reports

### 4-input Priority Arbiter

Located in `Assignment_2/priority_arbiter/`, this design grants only one requester per clock cycle. Requester `X0` has the highest priority and `X3` has the lowest priority.

The RTL registers the priority-encoded grant so that the selected grant remains stable between clock edges.

### Clock Gating Circuit

Located in `Assignment_2/clock_gating/`, this is a latch-based integrated clock gating implementation intended to prevent glitches. A scan/test enable bypasses functional clock gating during test mode.

### 8-bit Register Controller

Located in `Assignment_2/reg_controller/`, this design provides freeze and swap control for two registers:

- Normal operation: register A loads `din`, and register B captures the previous value of A.
- Freeze: both registers retain their values.
- Swap: A and B exchange values in one clock cycle.
- Freeze has priority over swap.

## Assignment 3

### CDC Pulse-Swallowing Case Study

The pulse-swallowing implementation demonstrates why directly synchronizing short pulses can lose commands when the source and destination clocks are asynchronous and unrelated.

The fixed handshake implementation uses a request/acknowledge protocol to ensure that each command generated in clock domain A is retained until clock domain B acknowledges it.

Key areas:

- `pulse_swallowing/` - Broken pulse crossing demonstration
- `handshake/` - Four-way FSM request/acknowledge implementation
- Separate reset and asynchronous clock domains
- Verilog/SystemVerilog testbenches for functional verification
- Design Compiler synthesis scripts and timing reports

The intended verification result is:

```text
exec_count == producer_pulse_count
```

This confirms that commands are not lost across the CDC boundaries.

## EDA Tools

The repository contains outputs and scripts associated with Synopsys tools, including:

- Verilog Compiler and VCS for RTL simulation
- Verdi for waveform viewing
- Design Compiler (DC) for synthesis
- PrimeTime (PT) for static timing analysis
- Synopsys library data and standard timing/power report formats

Tool versions and environment variables may differ between systems. The included scripts and logs document the flows used during the assignment.

## Generated Files

In addition to source RTL and testbenches, the repository includes:

- `.log` reports from simulation and synthesis
- `.vcd` and `.fsdb` waveform data
- `.saif` switching activity files
- Synthesized Verilog netlists
- Synopsys database and revision directories
- `.tcl` synthesis, timing, and simulation scripts

Generated tool directories should not be treated as the primary source files.

## Author

Athar Ashraf
