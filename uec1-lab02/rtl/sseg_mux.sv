module sseg_mux (
    input logic [3:0] input0, input1, input2, input3,
    input logic [3:0] sel,
    output logic [3:0] input_selected
);

always_comb begin
    case(sel)
        4'b1110: begin
            input_selected = input0;
        end
        4'b1101: begin
            input_selected = input1;
        end
        4'b1011: begin
            input_selected = input2;
        end
        4'b0111: begin
            input_selected = input3;
        end
        default: begin
            input_selected = 4'bxxxx;
        end
    endcase
end

endmodule