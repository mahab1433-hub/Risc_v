`timescale 1ns/1ps

module mux2x1_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    reg         Sel;
    wire [31:0] Y;

    mux2x1 uut (
        .A(A),
        .B(B),
        .Sel(Sel),
        .Y(Y)
    );

    initial begin

        $dumpfile("sim/mux2x1.vcd");
        $dumpvars(0, mux2x1_tb);

        A = 32'd100;
        B = 32'd200;

        Sel = 1'b0;
        #10;

        Sel = 1'b1;
        #10;

        A = 32'd500;
        B = 32'd1000;

        Sel = 1'b0;
        #10;

        Sel = 1'b1;
        #10;

        $finish;

    end

endmodule