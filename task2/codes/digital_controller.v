module digital_controller (
    input  a,
    input  b,
    input  rst,
    input  enable,
    output y
);

    // Active-high reset: rst=1 forces y low.
    assign y = (~rst) & enable & a & b;

endmodule
