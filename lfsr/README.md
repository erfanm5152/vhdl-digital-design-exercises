# 64-bit linear-feedback shift register

This 64-bit LFSR updates its most significant bit from the XOR of taps 22, 6, 0 and 58 and shifts the rest of the register right. The two architectures use concatenation and an explicit shift, respectively. Reset seeds bits 60, 22 and 0. [RTL](q4-4.srcs/sources_1/new/LFSR.vhd)

![GHDL waveform comparing both LFSR output buses through reset and clock edges](simulation.png)

The bench drives the same clock and reset into both designs. The two output buses agree throughout this run. The seeded value `1000000000400001` is followed by `0800000000200000` in hexadecimal.

Open [the Vivado project](q4-4.xpr) and run [the comparison bench](q4-4.srcs/sim_1/new/test_bench.vhd). Display both output buses in hexadecimal.
