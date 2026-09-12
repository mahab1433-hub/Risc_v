`timescale 1ns/1ps

module alu_control_tb;

    reg [1:0] ALUOp;
    reg [2:0] funct3;
    reg funct7_bit5;

    wire [2:0] ALU_Control;


    // Unit Under Test
    alu_control uut (
        .ALUOp(ALUOp),
        .funct3(funct3),
        .funct7_bit5(funct7_bit5),
        .ALU_Control(ALU_Control)
    );


    initial begin

        $dumpfile("sim/alu_control.vcd");
        $dumpvars(0, alu_control_tb);


        // -------------------------
        // TEST 1: LOAD / STORE
        // Expected: ADD
        // -------------------------

        ALUOp = 2'b00;
        funct3 = 3'b000;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 2: BRANCH
        // Expected: SUB
        // -------------------------

        ALUOp = 2'b01;
        funct3 = 3'b000;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 3: R-TYPE ADD
        // -------------------------

        ALUOp = 2'b10;
        funct3 = 3'b000;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 4: R-TYPE SUB
        // -------------------------

        ALUOp = 2'b10;
        funct3 = 3'b000;
        funct7_bit5 = 1'b1;

        #10;


        // -------------------------
        // TEST 5: AND
        // -------------------------

        ALUOp = 2'b10;
        funct3 = 3'b111;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 6: OR
        // -------------------------

        ALUOp = 2'b10;
        funct3 = 3'b110;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 7: XOR
        // -------------------------

        ALUOp = 2'b10;
        funct3 = 3'b100;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 8: SLT
        // -------------------------

        ALUOp = 2'b10;
        funct3 = 3'b010;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 9: ADDI
        // -------------------------

        ALUOp = 2'b11;
        funct3 = 3'b000;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 10: ANDI
        // -------------------------

        ALUOp = 2'b11;
        funct3 = 3'b111;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 11: ORI
        // -------------------------

        ALUOp = 2'b11;
        funct3 = 3'b110;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 12: XORI
        // -------------------------

        ALUOp = 2'b11;
        funct3 = 3'b100;
        funct7_bit5 = 1'b0;

        #10;


        // -------------------------
        // TEST 13: SLTI
        // -------------------------

        ALUOp = 2'b11;
        funct3 = 3'b010;
        funct7_bit5 = 1'b0;

        #10;


        $finish;

    end

endmodule