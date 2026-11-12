module counters (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    output logic [3:0] value1, value2,
    output logic overflow1, overflow2
);

counter #(
    .MAX_COUNT(5)
) counter1 (
    .clk,
    .rst_n,
    .enabled,
    .value(value1),
    .overflow(overflow1)
);

counter #(
    .MAX_COUNT(3)
) counter2 (
    .clk,
    .rst_n,
    .enabled(overflow1),
    .value(value2),
    .overflow(overflow2)
);

endmodule