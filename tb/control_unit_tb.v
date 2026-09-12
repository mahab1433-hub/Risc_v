`timescale 1ns/1ps

module control_unit_tb;

    reg [6:0] opcode;

    wire RegWrite;
    wire ALUSrc;
    wire MemRead;
    wire MemWrite;
    wire MemtoReg;
    wire Branch;
    wire [1:0] ALUOp;


    // Unit Under Test
    control_unit uut (
        .opcode(opcode),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemtoReg(MemtoReg),
        .Branch(Branch),
        .ALUOp(ALUOp)
    );


    initial begin

        $dumpfile("sim/control_unit.vcd");
        $dumpvars(0, control_unit_tb);

        // -------------------------
        // TEST 1: R-TYPE
        // -------------------------

        opcode = 7'b0110011;
        #10;


        // -------------------------
        // TEST 2: I-TYPE ALU
        // -------------------------

        opcode = 7'b0010011;
        #10;


        // -------------------------
        // TEST 3: LOAD (LW)
        // -------------------------

        opcode = 7'b0000011;
        #10;


        // -------------------------
        // TEST 4: STORE (SW)
        // -------------------------

        opcode = 7'b0100011;
        #10;


        // -------------------------
        // TEST 5: BRANCH (BEQ)
        // -------------------------

        opcode = 7'b1100011;
        #10;


        // -------------------------
        // TEST 6: INVALID OPCODE
        // -------------------------

        opcode = 7'b1111111;
        #10;


        $finish;

    end

endmodule