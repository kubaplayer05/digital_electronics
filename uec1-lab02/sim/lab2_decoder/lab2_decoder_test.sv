module lab2_decoder_test;

logic [3:0] dec;
logic [6:0] result, result_expected;
logic [6:0] expected[11];

lab2_decoder dut(.dec, .result);

initial begin
    expected = '{
        7'b1000000,  // 0
        7'b1111001,  // 1
        7'b0100100,  // 2
        7'b0110000,  // 3
        7'b0011001,  // 4
        7'b0010010,  // 5
        7'b0000010,  // 6
        7'b1111000,  // 7
        7'b0000000,  // 8
        7'b0000000,  // 9
        7'bxxxxxxx  // 10
    };

    for (int i = 0; i < 11; i++) begin
        dec = i;
        result_expected = expected[i];
        #1

        assert (result === result_expected) else
            $error("dec: %0d, exp: 0b%b, rcv: 0b%b", dec, result_expected, result);
    end

    $finish;
end

endmodule
