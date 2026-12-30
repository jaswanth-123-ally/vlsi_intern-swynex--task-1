module digital_controller_tb;

    reg a;
    reg b;
    reg rst;
    reg enable;
    wire y;

    integer i;
    integer errors;
    reg expected_y;

    digital_controller uut (
        .a(a),
        .b(b),
        .rst(rst),
        .enable(enable),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, digital_controller_tb);

        errors = 0;
        $display("Time | rst enable a b | expected y | observed y");

        // Apply all 16 combinations of the four 1-bit inputs.
        for (i = 0; i < 16; i = i + 1) begin
            {rst, enable, a, b} = i;
            #10;

            // Only 0,1,1,1 (binary 0111, decimal 7) should produce 1.
            expected_y = (i == 7);
            $display("%0t |   %b     %b   %b %b |      %b    |      %b",
                     $time, rst, enable, a, b, expected_y, y);

            if (y !== expected_y) begin
                $display("ERROR: mismatch at input combination %0d", i);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: all 16 input combinations matched.");
        else
            $display("FAIL: %0d mismatch(es) found.", errors);

        $finish;
    end

endmodule
