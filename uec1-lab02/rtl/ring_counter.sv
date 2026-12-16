module ring_counter #(
    parameter int SIZE = 4,
    parameter logic HOT_BIT = 1
) (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    output logic [SIZE-1:0] value
);

/* Local variables and signals */
logic [SIZE-1:0] value_nxt;
localparam logic [SIZE-1:0] RESET_VAL = {HOT_BIT, {SIZE-1{~HOT_BIT}}};

/* Module internal logic */

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        value <= RESET_VAL;
    end else begin
        value <= value_nxt;
    end
end

always_comb begin
    value_nxt = value;

    if (enabled) begin
        value_nxt = {value[0], value[SIZE-1:1]};
    end
end

endmodule
