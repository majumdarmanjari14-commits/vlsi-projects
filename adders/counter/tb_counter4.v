module tb;
    reg clk = 0, rst_n = 0;
    wire [3:0] count;

    counter4 dut (.clk(clk), .rst_n(rst_n), .count(count));

    always #5 clk = ~clk;          // the clock: flips every 5 time units

    initial begin
        $dumpfile("dump.vcd"); $dumpvars(0, tb);
        #12 rst_n = 1;             // hold reset, then let it run
        #200 $finish;
    end

    initial $monitor("t=%0t rst_n=%b count=%0d", $time, rst_n, count);
endmodule
