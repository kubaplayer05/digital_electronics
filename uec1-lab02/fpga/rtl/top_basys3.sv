module top_basys3 (
    input logic [15:0] sw,
    input logic clk,
    input logic btnC,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca 
);

top u_top (
    .clk,
    .rst_n(~btnC),
    .digit0(sw[3:0]),
    .digit1(sw[7:4]),
    .digit2(sw[11:8]),
    .digit3(sw[15:12]),
    .sseg_an,
    .sseg_ca
);

endmodule