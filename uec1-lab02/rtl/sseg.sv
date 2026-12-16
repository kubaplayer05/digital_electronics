module sseg (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca
);

logic [3:0] digit_selected;

ring_counter #(
    .HOT_BIT(0)
) u_ring_counter (
    .clk,
    .rst_n,
    .enabled,
    .value(sseg_an)
);

sseg_mux u_sseg_mux (
    .input0(digit0),
    .input1(digit1),
    .input2(digit2),
    .input3(digit3),
    .sel(sseg_an),
    .input_selected(digit_selected)
);

hex2sseg u_hex2sseg (
    .hex(digit_selected),
    .result(sseg_ca)
);

endmodule
