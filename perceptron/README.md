# Integer perceptron

The combinational circuit takes 16 integer inputs, multiplies them by fixed weights and adds a bias of 3. The ReLU function returns the positive sum or zero. [RTL](q6.srcs/sources_1/new/perceptron.vhd)

![The 16 weighted contributions from the testbench sum to 96, and a bias of 3 gives a ReLU output of 99](simulation.png)

For the bundled inputs, the weighted contributions sum to **96**. Adding the bias gives **99**, which is also the simulated output `o` after ReLU.

Open [the Vivado project](q6.xpr) and select [the active testbench](q6.srcs/sim_1/new/test_bench.vhd). Display the integer signals in signed decimal.
