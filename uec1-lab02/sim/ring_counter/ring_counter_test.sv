module ring_counter_test;

/* Local variables and signals */

localparam int SIZE = 4;
localparam logic HOT_BIT = 0;
localparam logic [SIZE-1:0] RESET_VAL = {HOT_BIT, {SIZE-1{~HOT_BIT}}};

logic clk, rst_n;
logic enabled;
logic [SIZE-1:0] value, expected;

/* Submodules placement */

ring_counter #(
    .SIZE(SIZE),
    .HOT_BIT(HOT_BIT)
) dut (
    .clk,
    .rst_n,
    .enabled,
    .value
);

/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_enabled_counter();
    enabled = 1'b1;

    reset();
    expected = RESET_VAL;

    for (int i = 0; i < 16; ++i) begin
        assert (value == expected) else begin
            $error("value: exp: %b, rcv: %b", expected, value);
        end

        expected = {expected[0], expected[SIZE-1:1]};
        @(negedge clk);
    end
endtask


/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    rst_n = 1'b1;
    enabled = 1'b0;

    test_enabled_counter();

    $finish;
end

endmodule
