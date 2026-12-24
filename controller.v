// Combinational output gate for the practice digital controller.
// y = 1 only when reset = 0, enable = 1, input_a = 1 and input_b = 1.
// reset is active high. No clock, no stored state.
`default_nettype none
module controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire y
);
    assign y = ~reset & enable & input_a & input_b;
endmodule
`default_nettype wire
