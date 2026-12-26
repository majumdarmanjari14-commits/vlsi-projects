module tb;
    reg clk = 0, rst_n = 0, en = 0, up = 1;
    wire [3:0] count;
    integer expected = 0, errors = 0;

    bcd_counter dut (.clk(clk), .rst_n(rst_n), .en(en), .up(up), .count(count));

    always #5 clk = ~clk;

    // reference model: what the counter should do at each rising edge
    always @(posedge clk)
        if (rst_n && en) begin
            if (up) expected = (expected == 9) ? 0 : expected + 1;
            else    expected = (expected == 0) ? 9 : expected - 1;
        end

    // checker: compare halfway through each tick
    always @(negedge clk)
        if (rst_n && count !== expected) begin
            errors = errors + 1;
            $display("WRONG at t=%0t: count=%0d, expected %0d", $time, count, expected);
        end

    initial begin
        $dumpfile("dump.vcd"); $dumpvars(0, tb);
        #12 rst_n = 1;
        en = 1; up = 1; repeat (12) @(negedge clk);   // count up past 9
        en = 0;         repeat (3)  @(negedge clk);   // hold
        en = 1; up = 0; repeat (12) @(negedge clk);   // count down past 0
        $display("Done: %0d errors", errors);
        $finish;
    end

    initial $monitor("t=%0t en=%b up=%b count=%0d", $time, en, up, count);
endmodule
