# vlsi-projects

Digital design projects in Verilog, built with open-source tools
(Icarus Verilog, GTKWave, Yosys, OpenLane, Sky130).

## Projects
- **calculator/**: 4-bit calculator (add, subtract, multiply, divide)
  - `op`: 00 = add, 01 = subtract, 10 = multiply, 11 = divide
  - 8-bit result, because the largest answer is 15 × 15 = 225
  - `error` flag goes high on divide by zero
- **Optimization:** `calculator_shared.v` shares one adder for add and subtract
  (a − b = a + ~b + 1): 438 → 420 cells in Yosys, same test results.
- **adders/**: full adder and 4-bit ripple-carry adder, verified on all 512 input combinations with a self-checking testbench
- **barrel_shifter/**: 8-bit logarithmic barrel shifter (3 mux stages), verified on all 2,048 inputs; 24 cells, 3-level path in Yosys, identical to synthesized `<<`
- **traffic_light/**: traffic light controller, taken from RTL to GDS
  - Moore FSM, 4 states, written in the standard 3-block style
    (state register, next-state logic, output logic)
  - Side-road car sensor: main road stays green until a car is waiting
  - Verified with a safety-property testbench (one road is always red)
  - Synthesis: 6 flip-flops (2 state + 4 timer) in Yosys
  - Physical design on the Sky130 PDK with LibreLane (OpenLane 2):
    0 DRC errors, 0 LVS errors, timing met at 50 MHz across all PVT corners
    (worst setup slack +13.2 ns). The same design also closed timing at
    200 MHz (slack +1.2 ns). so it worked. 

  ![State diagram](traffic_light/state%20diagram%20of%20FSM.jpeg)
  ![Chip layout](traffic_light/layout.png.png)
