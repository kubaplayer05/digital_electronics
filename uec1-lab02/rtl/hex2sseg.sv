module hex2sseg (
    input logic[3:0] hex,
    output logic[6:0] result
);

always_comb begin
    case(hex)
        4'd0: begin
            result = 7'b1000000;
        end
        4'd1: begin
            result = 7'b1111001;
        end
        4'd2: begin
            result = 7'b0100100;
        end
        4'd3: begin
            result = 7'b0110000;
        end
        4'd4: begin
            result = 7'b0011001;
        end
        4'd5: begin
            result = 7'b0010010;
        end
        4'd6: begin
            result = 7'b0000010;
        end
        4'd7: begin
            result = 7'b1111000;
        end
        4'd8: begin
            result = 7'b0000000;
        end
        4'd9: begin
            result = 7'b0010000;
        end
        4'd10: begin
            result = 7'b0001000;
        end
        4'd11: begin
            result = 7'b0000011;
        end
        4'd12: begin
            result = 7'b1000110;
        end
        4'd13: begin
            result = 7'b0100001;
        end
        4'd14: begin
            result = 7'b0000110;
        end
        4'd15: begin
            result = 7'b0001110;
        end
        default: begin
            result = 7'bxxxxxxx;
        end
    endcase
end

endmodule
