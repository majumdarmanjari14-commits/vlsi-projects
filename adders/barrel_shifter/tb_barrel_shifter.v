module tb;
    reg  [7:0] din;
    reg  [2:0] shamt;
    wire [7:0] dout;
    integer i, j, errors = 0;

    barrel_shifter dut (.din(din), .shamt(shamt), .dout(dout));

    initial begin
        for (i = 0; i < 256; i = i + 1)
            for (j = 0; j < 8; j = j + 1) begin
                din = i; shamt = j; #1;
                if (dout !== (din << shamt)) begin
                    errors = errors + 1;
                    $display("WRONG: %b << %d gave %b", din, shamt, dout);
                end
            end
        $display("Done: %0d errors out of 2048 tests", errors);
        $finish;
    end
endmodule

