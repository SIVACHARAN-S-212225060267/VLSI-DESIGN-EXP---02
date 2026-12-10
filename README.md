# VLSI-DESIGN-EXP-02

# Ex No: 02 - Design and Simulation of a CMOS AOI21 Complex Gate using EDA Tools

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and simulate the complex CMOS gate **Y = (A + B·C)'** using Synopsys EDA tools and verify it for all input combinations using transient analysis.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – CMOS schematic design.
- Synopsys PrimeWave Design Environment – simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – circuit simulation.

### Process Design Kit (PDK)
- CMOS technology library (e.g. 180 nm / 45 nm node).

### Computer System
- Minimum **4 GB RAM**, multi-core processor, Linux OS compatible with the Synopsys tools.

### Cross-check used for the results in this repository
- `ngspice-42` with the generic 180 nm Level-1 models in `models.inc` (VDD = 1.8 V). The netlist is plain SPICE, so it can be run unchanged in PrimeSim HSPICE after pointing `.include` to the PDK models.

## Circuit description
| Network | Device | Gate | Connection |
|---|---|---|---|
| Pull-down | N1 | A | Y – GND |
| Pull-down | N2 | B | Y – X (in series with N3) |
| Pull-down | N3 | C | X – GND |
| Pull-up | P1 | A | VDD – P (series with the parallel pair) |
| Pull-up | P2 | B | P – Y |
| Pull-up | P3 | C | P – Y |

PDN: N1 ∥ (N2 series N3). PUN: P1 series (P2 ∥ P3) – the dual network. Series stacks are made 2× wider (2·Wn, 2·Wp) to keep the drive strength of the inverter. Inputs: C toggles every 10 ns, B every 20 ns, A every 40 ns, so all 8 combinations occur in 80 ns.

## Truth table
| A | B | C | Y |
|---|---|---|---|
| 0 | 0 | 0 | 1 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 |

## Procedure

### 1. Launch Synopsys Custom Compiler
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and attach the CMOS technology PDK.
3. Create a new schematic cell view for the design.

### 2. Schematic design
1. Select three NMOS (N1–N3) and three PMOS (P1–P3) transistors.
2. Build the pull-down network: N1 in parallel with the series pair N2–N3; gates to A, B, C respectively.
3. Build the pull-up network as its dual: P1 in series with the parallel pair P2 ∥ P3.
4. Connect the common node of both networks to output `Y`; bulk of PMOS to VDD, bulk of NMOS to GND.
5. Add VDC (VDD), three VPULSE sources (A, B, C) and a load capacitor on `Y`.

### 3. Simulation
1. Check and save the schematic; verify the electrical connections.
2. Create a testbench (VDC supply + VPULSE sources, load capacitor on the output).
3. Launch PrimeWave Design Environment and select PrimeSim HSPICE.
4. Configure **transient analysis** (stop time, rise/fall time, pulse width and period as in the netlist).
5. Run the simulation and view the waveforms.

### 4. Command used for the cross-check
```
ngspice -b -o sim.log aoi21.sp
```

## Files
| File | Description |
|---|---|
| `aoi21.sp` | SPICE netlist / testbench of the circuit |
| `models.inc` | generic 180 nm MOS models |
| `simulation_output.txt` | simulation report (same as below) |

## Output (transient analysis)
```
Ex 02 - CMOS AOI21 : Y = (A + B.C)'
Simulator: ngspice-42 (generic 180 nm Level-1 models, VDD=1.8 V)

    A |     B |     C |  Y(V) | Y(exp) | result
-----------------------------------------------
    0 |     0 |     0 |    1.800 |        1 | PASS
    0 |     0 |     1 |    1.800 |        1 | PASS
    0 |     1 |     0 |    1.800 |        1 | PASS
    0 |     1 |     1 |    0.000 |        0 | PASS
    1 |     0 |     0 |    0.000 |        0 | PASS
    1 |     0 |     1 |    0.000 |        0 | PASS
    1 |     1 |     0 |    0.000 |        0 | PASS
    1 |     1 |     1 |    0.000 |        0 | PASS

Functional check: 8/8 input combinations PASS

Digital waveform (1 ns per character, ▔ = logic 1, ▁ = logic 0)
    A ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
    B ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
    C ▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔
    Y ▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁
```

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`simulation_output.txt`, ngspice).*

## Results
1. The AOI21 complex gate Y = (A + BC)' was designed using Synopsys EDA tools.
2. Transient analysis for all 8 input combinations matches the truth table (8/8 PASS).
