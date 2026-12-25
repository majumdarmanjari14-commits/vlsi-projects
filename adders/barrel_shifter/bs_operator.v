
module barrel_shifter (
    input  [7:0] din,
    input  [2:0] shamt,
    output [7:0] dout
);

       assign dout = din << shamt;

endmodule

