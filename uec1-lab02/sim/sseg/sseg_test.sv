module sseg_test;

/* Local variables and signals */

logic clk, rst_n, enabled;
logic [3:0] digit0, digit1, digit2, digit3;

logic [3:0] sseg_an;
logic [6:0] sseg_ca;

/* Submodules placement */

sseg dut (
    .clk,
    .rst_n,
    .enabled,
    .digit0,
    .digit1,
    .digit2,
    .digit3,
    .sseg_an,
    .sseg_ca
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

    for (int i = 0; i < 64; ++i) begin
        @(posedge clk);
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

    digit0 = 1;
    digit1 = 2;
    digit2 = 3;
    digit3 = 4;

    test_enabled_counter();

    $finish;
end

endmodule
