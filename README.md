# VHDL Digital Design Exercises

Five System Design coursework projects with VHDL components, Vivado projects and simulation benches. The pictures in the exercise READMEs were produced from the supplied benches in GHDL. The hardware was studied at the simulation level.

| Exercise | What the example shows |
| --- | --- |
| [Traffic-light FSM](traffic-light/) | Vehicle and pedestrian light phases and emergency inputs |
| [64-bit LFSR](lfsr/) | The same sequence from two implementations |
| [Perceptron](perceptron/) | A 16-input weighted sum and ReLU result |
| [Parallel-to-serial converter](parallel-to-serial/) | Baud-rate clock and LSB-first serial output |
| [Debounce](debounce/) | The response of two filters to the same switch bounce |

Open the exercise's `.xpr` in Vivado. Set its `sim_1` test bench as the simulation top, run behavioral simulation, and inspect the signals listed in the exercise README.

## Checks to make in simulation

| Exercise | Values to compare |
| --- | --- |
| Traffic lights | Watch both direction outputs when the emergency signals rise and fall. Match the output patterns to the green, yellow and red encodings on the exercise page. |
| LFSR | Compare both output buses on every shift. The seeded word should move from `1000000000400001` to `0800000000200000` after the first active shift. |
| Perceptron | Add the signed products first, then add the bias and apply ReLU. The fixture gives `96 + 3 = 99`. |
| Parallel-to-serial | Group samples by the divided clock and compare them with the bits of the loaded word from least significant to most significant. |
| Debounce | Compare how quickly each filter clears following a short cluster of bounce edges. The three-sample AND and the counter use different acceptance rules. |
