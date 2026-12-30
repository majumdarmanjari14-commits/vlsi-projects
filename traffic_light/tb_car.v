module tb;
    reg clk = 0, rst_n = 0, car = 0;
    wire [2:0] main_light, side_light;
    integer errors = 0;

    traffic_light dut (.clk(clk), .rst_n(rst_n), .car(car), .main_light(main_light), .side_light(side_light));

    always #5 clk = ~clk;

    always @(negedge clk)
        if (main_light != 3'b100 && side_light != 3'b100) begin
            errors = errors + 1;
            $display("DANGER at t=%0t: neither road is red!", $time);
        end

    initial begin
        $dumpfile("dump.vcd"); $dumpvars(0, tb);
        #12 rst_n = 1;
        repeat (10) @(negedge clk);              // no car: main must stay green
        if (main_light != 3'b001) begin
            errors = errors + 1;
            $display("WRONG: main road left green with no car waiting");
        end
        car = 1; repeat (3) @(negedge clk);      // a car arrives
        car = 0; repeat (15) @(negedge clk);     // let the cycle finish
        $display("Done: %0d errors", errors);
        $finish;
    end

    initial $monitor("t=%0t  car=%b  main=%b  side=%b", $time, car, main_light, side_light);
endmodule
