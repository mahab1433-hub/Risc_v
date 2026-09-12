`timescale 1ns/1ps

module immediate_generator_tb;

    reg [31:0] instruction;
    reg [2:0] imm_src;

    wire [31:0] immediate;


    immediate_generator uut (
        .instruction(instruction),
        .imm_src(imm_src),
        .immediate(immediate)
    );


    initial begin

        $dumpfile("sim/immediate_generator.vcd");
        $dumpvars(0, immediate_generator_tb);


        // -------------------------
        // I-TYPE
        // Immediate = 10
        // -------------------------

        instruction = 32'b00000000101000000000001010010011;
        imm_src = 3'b000;

        #10;


        // -------------------------
        // S-TYPE
        // -------------------------

        instruction = 32'b00000000010100000010000000100011;
        imm_src = 3'b001;

        #10;


        // -------------------------
        // B-TYPE
        // -------------------------

        instruction = 32'b00000000001000001000000001100011;
        imm_src = 3'b010;

        #10;


        // -------------------------
        // U-TYPE
        // -------------------------

        instruction = 32'b00000000000000000001000010110111;
        imm_src = 3'b011;

        #10;


        // -------------------------
        // J-TYPE
        // -------------------------

        instruction = 32'b00000000000100000000000001101111;
        imm_src = 3'b100;

        #10;


        $finish;

    end

endmodule