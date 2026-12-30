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
- **traffic_light/**: Moore FSM traffic light controller (4 states, 3-block style)
  with a side-road car sensor; safety-property testbench (one road always red);
  6 flip-flops in Yosys
