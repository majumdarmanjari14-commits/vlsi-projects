module tb;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    integer i, j, k, errors = 0;

    rca4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        for (i = 0; i < 16; i = i + 1)          // every a: 0 to 15
            for (j = 0; j < 16; j = j + 1)      // every b: 0 to 15
                for (k = 0; k < 2; k = k + 1) begin   // cin: 0 and 1
                    a = i; b = j; cin = k; #1;
                    if ({cout, sum} !== a + b + cin) begin
                        errors = errors + 1;
                        $display("WRONG: %d + %d + %d gave %d", a, b, cin, {cout, sum});
                    end
                end
        $display("Done: %0d errors out of 512 tests", errors);
        $finish;
    end
endmodule

