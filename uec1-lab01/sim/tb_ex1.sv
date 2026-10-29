module tb_ex1;

logic y;
bit a, b, c, d, e;

ex1 dut(.y, .a, .b, .c, .d, .e);

initial begin

    $monitor("[$monitor] time=%0t a: %b, b: %b, c: %b, d: %b, e: %b", $time ,a, b, c ,d ,e);

    for (int i = 0; i < 32; ++i) begin
        a = i[0];
        b = i[1];
        c = i[2];
        d = i[3];
        e = i[4];
        #1;
        
        assert (y == ~(a & b & c & d & e)) else
            $error("y: exp: 0b%b, rcv: 0b%b", ~(a & b & c & d & e), y);
    end

    $finish;
end

endmodule