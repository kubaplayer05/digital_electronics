module alarm_test;

logic y, y_expected;
bit a, b, c, d, e;

alarm dut(.y, .a, .b, .c, .d, .e);

initial begin

    // $monitor("[$monitor] time=%0t a: %b, b: %b, c: %b, d: %b, e: %b", $time ,a, b, c ,d ,e);

    for (int i = 0; i < 32; ++i) begin
        a = i[0];
        b = i[1];
        c = i[2];
        d = i[3];
        e = i[4];
        y_expected = ~(a & b & c & d & e);
        #1;
        
        assert (y == y_expected) else
            $error("y: exp: 0b%b, rcv: 0b%b, a: %b, b: %b, c: %b, d: %b, e: %b", y_expected, y, a, b, c ,d ,e);
        end

    $finish;
end

endmodule