SIMD CLA8 Magic Layout Files

Files
- cla8_simd.mag: top-level placement of CLA0, CLA1, and the carry-gating cell.
- cla4_simd_cell.mag: copy of the provided cla4_full_flat.mag geometry with a port exposing its existing C4_comb node.
- carry_gate.mag: transistor-level CMOS inverter + NAND2 + inverter layout, built from the provided inverter.mag and nand2.mag geometry.

Interconnection
- CLA0 C4_comb is connected to carry_gate COUT0.
- carry_gate CIN1 is connected to CLA1 C0.
- SIMD_MODE drives the carry-gate inverter input.
- CLK, VDD, and GND use shared top-level ports.
- The block output carry COUT0 remains available independently.

Top-level port order
CIN0 A0 B0 A1 B1 A2 B2 A3 B3 A4 B4 A5 B5 A6 B6 A7 B7 SIMD_MODE CLK S0 S1 S2 S3 S4 S5 S6 S7 COUT0 COUT8 vdd gnd

Open cla8_simd.mag in Magic with the cla4_simd_cell.mag and carry_gate.mag files in the same directory. The cells use the scmos technology naming present in the supplied layouts.
