`timescale 1ns/1ps

module adder_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    wire [31:0] Sum;

    adder uut (
        .A(A),
        .B(B),
        .Sum(Sum)
    );

    initial begin

        $dumpfile("sim/adder.vcd");
        $dumpvars(0, adder_tb);

        A = 32'd10;
        B = 32'd20;
        #10;

        A = 32'd100;
        B = 32'd200;
        #10;

        A = 32'd50;
        B = 32'd25;
        #10;

        $finish;

    end

endmodule