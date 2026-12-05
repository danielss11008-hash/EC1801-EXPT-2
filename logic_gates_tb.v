module tb2;
    reg a, b;
    wire y_and, y_or, y_not;

    // Instantiate the design under test (DUT)
    basic_gates uut (
        .a(a),
        .b(b),
        .y_and(y_and),
        .y_or(y_or),
        .y_not(y_not)
    );

    initial begin
        // ---- VCD dump setup ----
        $dumpfile("basic_gates.vcd");   // name of the VCD file to be generated
        $dumpvars(0, tb2);              // dump all signals in this testbench hierarchy

        // ---- Apply all 4 input combinations ----
        $monitor("Time=%0t a=%b b=%b | AND=%b OR=%b NOT(a)=%b", $time, a, b, y_and, y_or, y_not);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        #10 $finish;
    end
endmodule
