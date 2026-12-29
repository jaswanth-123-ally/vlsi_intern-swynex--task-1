module digital_controller (
    input rst,
    input enable,
    input a,
    input b,
    output y
);

assign y = (~rst) & enable & a & b;

endmodule
