# Switch debounce

The source implements two filters for a sampled button input. One counts consecutive samples after a transition. The other shifts three recent samples through flip-flops and ANDs them. The bench exercises both architectures. [RTL](q8.srcs/sources_1/new/debounce.vhd)

![Simulated switch bounce and the two filtered outputs](simulation.png)

The input toggles several times from 260 to 268 ns. The AND-based output falls at 270 ns and the counter-based output falls at 370 ns in this run. The three-input AND clears as soon as a sampled low reaches the chain and takes three sampled highs to assert.

Open [the Vivado project](q8.xpr) and run [the two-filter bench](q8.srcs/sim_1/new/test_bench.vhd) for 400 ns. Compare the input with `debounced_button1` and `debounced_button2`.
