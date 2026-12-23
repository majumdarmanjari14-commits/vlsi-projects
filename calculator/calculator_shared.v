module calculator(
    input      [3:0] a,
    input      [3:0] b,
    input      [1:0] op,
    output reg [7:0] result,
    output reg       error
);
    wire [7:0] bb  = (op == 2'b01) ? ~{4'b0, b} : {4'b0, b};
    wire [7:0] sum = {4'b0, a} + bb + (op == 2'b01);
    always @(*) begin
        result = 8'd0;
        error  = 1'b0;
        case (op)
            2'b00, 2'b01: result = sum;
            2'b10: result = a * b;
            2'b11: begin
                if (b == 0)
                    error = 1'b1;
                else
                    result = a / b;
            end
        endcase
    end
endmodule
