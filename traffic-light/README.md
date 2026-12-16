# Traffic-light controller

The finite-state machine sequences the north–south and east–west directions through green and yellow. Sensors and emergency inputs affect phase transitions. The controller also drives pedestrian lamps and routes the timer through a seven-segment decoder. [Controller source](traffic_redlight.srcs/sources_1/new/Traffic_Light_Controller.vhd)

![Simulated north–south and east–west lamps with both emergency signals](simulation.png)

The bench requests an east–west emergency from 5 to 10 seconds and a north–south emergency from 18 to 20 seconds. The plot aligns those requests with the observed lamp changes. The vehicle outputs encode green as `100`, yellow as `010` and red as `001`.

Open [the Vivado project](traffic_redlight.xpr) and run the [behavioral bench](traffic_redlight.srcs/sim_1/new/test_bench.vhd) for 65 seconds of simulated time. Watch `lights_N`, `lights_E`, both emergency inputs, and the timer outputs.
