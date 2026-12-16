# Parallel-to-serial converter

The component loads a 32-bit word into a shift register. A divided clock advances transmission and the least significant bit appears on `DATA` first. The divider targets approximately 115.2 kbaud with the reference clock used in the bench. [RTL](q7.srcs/sources_1/new/parallel_to_serial.vhd)

![Simulated load pulse, divided serial clock and early serial-data bits](simulation.png)

The bench uses a 25 MHz reference clock and loads `0x801F9120`. The picture shows the load, divider and the first output bits. The first eight bits in transmission order are `0 0 0 0 0 1 0 0`.

Open [the Vivado project](q7.xpr) and run [the behavioral bench](q7.srcs/sim_1/new/test_bench.vhd) for about 300 µs to inspect the full word. The output is undefined during load and after the final bit.

For the loaded word `0x801F9120`, inspect the bytes in transmission order from low to high. The groups below list the bits in the order they reach `DATA` within each byte.

| Source byte | Bits on `DATA` |
| --- | --- |
| `20` | `0 0 0 0 0 1 0 0` |
| `91` | `1 0 0 0 1 0 0 1` |
| `1F` | `1 1 1 1 1 0 0 0` |
| `80` | `0 0 0 0 0 0 0 1` |
