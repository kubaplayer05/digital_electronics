module mux4_4_test;

logic [3:0] input0, input1, input2, input3;
logic [3:0] sel;
logic [3:0] input_selected, input_expected;
logic [3:0] inputs[];
logic [3:0] selects[];

mux4_4 dut(.input0, .input1, .input2, .input3, .sel, .input_selected);

initial begin
    inputs = new [4];
    selects = new [4];

    input0 = 4'b0001;
    input1 = 4'b0010;
    input2 = 4'b0100;
    input3 = 4'b1000;

    inputs = '{input0, input1, input2, input3};
    selects = '{4'b1110, 4'b1101, 4'b1011, 4'b0111};

    for (int i = 0; i < 4; i++) begin
        sel = selects[i];
        input_expected = inputs[i];
        #1

        assert (input_selected == input_expected) else
            $error("exp: 0b%b, rcv: 0b%b", input_expected, input_selected);
    end

    $finish;
end

endmodule