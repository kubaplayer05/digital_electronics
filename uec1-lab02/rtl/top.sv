module top (
    input logic clk,
    input logic rst_n,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca
);

logic overflow;

counter #(
    .WIDTH(19),
    .MAX_COUNT(399_999)
) u_counter (
    .clk,
    .rst_n,
    .enabled(1'b1),
    .value(),
    .overflow
);

sseg u_sseg (
    .clk,
    .rst_n,
    .enabled(overflow),
    .digit0,
    .digit1,
    .digit2,
    .digit3,
    .sseg_an,
    .sseg_ca
);

endmodule