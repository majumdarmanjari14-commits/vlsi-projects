module bcd_counter (
    input            clk,
    input            rst_n,
    input            en,
    input            up,
    output reg [3:0] count
);

    always @(posedge clk or negedge rst_n) begin

        if (!rst_n)
            count <= 4'd0;

        else if (en) begin

            if (up) begin
                if (count == 4'd9)
                    count <= 4'd0;
                else
                    count <= count + 1;
            end

            else begin
                if (count == 4'd0)
                    count <= 4'd9;
                else
                    count <= count - 1;
            end

        end
    end

endmodule
