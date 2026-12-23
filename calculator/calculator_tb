module tb;
    reg  [3:0] a, b;
    reg  [1:0] op;
    wire [7:0] result;
    wire       error;

    calculator dut(
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .error(error));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        a=9;  b=6;  op=2'b00; #10;
        a=9;  b=6;  op=2'b01; #10;
        a=9;  b=6;  op=2'b10; #10;
        a=8;  b=2;  op=2'b11; #10;
        a=8;  b=0;  op=2'b11; #10;
        a=4;  b=5;  op=2'b00; #10;
        a=3;  b=5;  op=2'b01; #10;   // negative subtract: expect 254
        a=15; b=15; op=2'b10; #10;   // biggest multiply: expect 225
        $finish;
    end

    initial $monitor("a=%d b=%d op=%b result=%d error=%b", a, b, op, result, error);
endmodule
