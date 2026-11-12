module alarm (
    output logic y,
    input  logic a, b, c, d, e
);

assign y = ~(a & b & c & d & e);
endmodule