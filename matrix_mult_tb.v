module matrix_mult_tb;
    reg [7:0] a00, a01, a10, a11;
    reg [7:0] b00, b01, b10, b11;
    wire [15:0] c00, c01, c10, c11;

    matrix_mult uut(a00, a01, a10, a11, b00, b01, b10, b11, c00, c01, c10, c11);

    initial begin
        // A = [1 2; 3 4]
        a00 = 1; a01 = 2; a10 = 3; a11 = 4;
        // B = [5 6; 7 8]
        b00 = 5; b01 = 6; b10 = 7; b11 = 8;
        
        #10;
        // Expected C = [19 22; 43 50]
        $display("C00 = %d (Expected 19)", c00);
        $display("C01 = %d (Expected 22)", c01);
        $display("C10 = %d (Expected 43)", c10);
        $display("C11 = %d (Expected 50)", c11);
        $finish;
    end
endmodule
