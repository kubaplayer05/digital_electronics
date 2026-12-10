/* Copyright (C) 2025  AGH University of Krakow */

module fsm_test;


/* Local variables and signals */

localparam logic [5:0] MAX_COUNT = 52;
localparam logic [2:0] DONE_COUNT = 5;
localparam logic [3:0] LED_COUNT = 12;

logic clk, rst_n, en;
logic trigger, done, led;
logic exp_done, exp_led;



/* Submodules placement */

fsm #(
    .MAX_COUNT(MAX_COUNT),
    .DONE_COUNT(DONE_COUNT),
    .LED_COUNT(LED_COUNT)
) dut (
    .clk,
    .rst_n,
    .trigger,
    .en,
    .done,
    .led
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_non_triggered_fsm();
    for (int i = 0; i < 2; ++i) begin
        assert (!done) else begin
            $error("done: exp: %b, rcv: %b", 1'b0, done);
        end
        assert (!led) else begin
            $error("led: exp: %b, rcv: %b", 1'b0, led);
        end
        @(negedge clk);
    end
endtask

task test_triggered_fsm();
    @(negedge clk);
    trigger = 1'b1;

    fork
        begin
            @(negedge clk);
            trigger = 1'b0;
        end
        begin
            for (int i = 0; i < (MAX_COUNT + DONE_COUNT + 5); ++i) begin

                if(i == 40) en = 1'b0;

                @(negedge clk);
                exp_done = (i >= MAX_COUNT) && (i < MAX_COUNT + DONE_COUNT);
                exp_led = (i >= LED_COUNT) && (i < MAX_COUNT) && i[2] && en;

                assert (done == exp_done) else begin
                    $error("done exp: %b, rcv: %b", exp_done, done);
                end
                assert (led == exp_led) else begin
                    $error("led exp: %b, rcv: %b", exp_led, led);
                end
            end
        end
    join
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
    trigger = 1'b0;
    en = 1'b1;

    reset();

    test_non_triggered_fsm();
    test_triggered_fsm();

    $finish();
end

endmodule
