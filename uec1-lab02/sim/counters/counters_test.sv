/* Copyright (C) 2025  AGH University of Krakow */

module counters_test;


/* Local variables and signals */

logic clk, rst_n;

logic [3:0] value1, value2;
logic enabled;
logic overflow1, overflow2;


/* Submodules placement */

counters dut (
    .clk,
    .rst_n,
    .enabled,
    .value1, 
    .value2,
    .overflow1, 
    .overflow2
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_disabled_counters();
    enabled = 1'b0;

    reset();

    for (int i = 0; i < 2; ++i) begin
        assert (value1 == 4'b0 && value2 == 4'b0) else begin
            $error("value1: exp: %1d, rcv: %1d, value2: exp: %1d, rcv: %1d", 4'b0, value1, 4'b0, value2);
        end
        @(negedge clk);
    end
endtask

task test_enabled_counters();
    enabled = 1'b1;

    reset();

    for (int i = 0; i < 30; ++i) begin
        assert (value1 == i) else begin
            $error("value1: exp: %1d, rcv: %1d", i, value1);
        end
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

    test_disabled_counters();
    test_enabled_counters();

    $finish;
end

endmodule
