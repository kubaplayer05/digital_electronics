module top_test;

/* Local variables and signals */

logic clk, rst_n;
logic [3:0] digit0, digit1, digit2, digit3;

logic [3:0] sseg_an;
logic [6:0] sseg_ca;

/* Submodules placement */

top dut (
    .clk,
    .rst_n,
    .digit0,
    .digit1,
    .digit2,
    .digit3,
    .sseg_an,
    .sseg_ca
);

defparam dut.u_counter.MAX_COUNT = 10;

/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task show_digits(input logic [3:0] d3, d2, d1, d0);
    {digit3, digit2, digit1, digit0} = {d3, d2, d1, d0};

    repeat (2 * 4 * (dut.u_counter.MAX_COUNT + 1)) begin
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
    {digit3, digit2, digit1, digit0} = '0;

    reset();

    show_digits(4'h1, 4'h2, 4'h3, 4'h4);
    show_digits(4'hC, 4'hA, 4'hF, 4'hE);

    $finish;
end

endmodule
