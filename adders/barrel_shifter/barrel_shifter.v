
module barrel_shifter (
    input  [7:0] din,
    input  [2:0] shamt,
    output [7:0] dout
);

    wire [7:0] s1 = shamt[0] ? {din[6:0], 1'b0}  : din;

    wire [7:0] s2 = shamt[1] ? {s1[5:0], 2'b00} : s1;

    wire [7:0] s3 = shamt[2] ? {s2[3:0], 4'b0000} : s2;

    assign dout = s3;

endmodule

