module digital_controller_tb;

    reg rst;
    reg enable;
    reg a, b;
    wire y;

    integer i;

    digital_controller uut (
        .rst(rst),
        .enable(enable),
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, digital_controller_tb);

        $display("rst= enable= a= b= | y=");

        for (i = 0; i < 16; i = i + 1) begin
            {rst, enable, a, b} = i;
            #10;
            $display("%b   %b      %b %b | %b",
                     rst, enable, a, b, y);
        end

        $finish;
    end

endmodule
