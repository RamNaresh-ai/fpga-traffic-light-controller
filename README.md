FPGA Traffic Light Controller

A two-way (North-South / East-West) traffic light controller designed in Verilog HDL as a Moore Finite State Machine, with an independent clock divider per direction and fail-safe state transitions. Verified through simulation and written to be synthesizable for FPGA implementation.

Features
Moore FSM: outputs depend only on the current state
Separate clock divider for each intersection direction
Timed red, yellow and green phases
Fail-safe design: reset and any undefined state go to ALL RED
All-red clearance phase between directions
Self-checking testbench that flags conflicting greens
FSM Design
State	North-South	East-West	Duration
ALL_RED_A	Red	Red	2 s
NS_GREEN	Green	Red	10 s
NS_YELLOW	Yellow	Red	3 s
ALL_RED_B	Red	Red	2 s
EW_GREEN	Red	Green	10 s
EW_YELLOW	Red	Yellow	3 s

Transitions run in the order above and loop back to ALL_RED_A. Reset starts in ALL_RED_A.

State diagram

Project Structure
├── src/
│   ├── clock_divider.v   # system clock to 1 Hz tick
│   ├── traffic_fsm.v     # Moore FSM and output logic
│   └── top.v             # top-level module
├── tb/
│   └── traffic_tb.v      # self-checking testbench
├── images/
│   ├── state_diagram.png
│   └── waveform.png
└── README.md
Simulation

Tools: Icarus Verilog and GTKWave.

bash
iverilog -o sim src/*.v tb/traffic_tb.v
vvp sim
gtkwave dump.vcd

The testbench uses a small divider value so a full cycle finishes quickly, and prints PASS if the two directions are never green at the same time.

Waveform

FPGA Implementation

The design is synthesizable. Set the DIV parameter in top.v to your board's clock frequency in Hz (default 50,000,000 for a 50 MHz clock), then map ns_light and ew_light to LED pins in your board's constraints file.

Skills Demonstrated

Moore FSM design, clock division, HDL simulation and verification, fail-safe digital design.

Author

Ram Naresh Sameera Reddy T R • GitHub • ramnareshsameerareddytr@gmail.com
