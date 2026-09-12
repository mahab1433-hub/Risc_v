`timescale 1ns/1ps

module riscv_cpu (

    input clk,
    input reset

);

    // =========================================================
    // 1. PROGRAM COUNTER
    // =========================================================

    wire [31:0] pc;
    wire [31:0] pc_next;

    program_counter PC (
        .clk(clk),
        .reset(reset),
        .pc_next(pc_next),
        .pc(pc)
    );


    // =========================================================
    // 2. INSTRUCTION MEMORY
    // =========================================================

    wire [31:0] instruction;

    instruction_memory IMEM (
        .address(pc),
        .instruction(instruction)
    );


    // =========================================================
    // 3. INSTRUCTION FIELDS
    // =========================================================

    wire [6:0] opcode;
    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [4:0] rd;
    wire [2:0] funct3;
    wire       funct7_bit5;

    assign opcode       = instruction[6:0];
    assign rd           = instruction[11:7];
    assign funct3       = instruction[14:12];
    assign rs1          = instruction[19:15];
    assign rs2          = instruction[24:20];
    assign funct7_bit5  = instruction[30];


    // =========================================================
    // 4. CONTROL UNIT
    // =========================================================

    wire       RegWrite;
    wire       ALUSrc;
    wire       MemRead;
    wire       MemWrite;
    wire       MemtoReg;
    wire       Branch;

    wire [1:0] ALUOp;
    wire [2:0] imm_src;

    control_unit CU (
        .opcode(opcode),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemtoReg(MemtoReg),
        .Branch(Branch),
        .ALUOp(ALUOp),
        .imm_src(imm_src)
    );


    // =========================================================
    // 5. ALU CONTROL
    // =========================================================

    wire [2:0] ALU_Control;

    alu_control ALU_CU (
        .ALUOp(ALUOp),
        .funct3(funct3),
        .funct7_bit5(funct7_bit5),
        .ALU_Control(ALU_Control)
    );


    // =========================================================
    // 6. REGISTER FILE
    // =========================================================

    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] write_back_data;

    register_file RF (
        .clk(clk),
        .reset(reset),
        .we(RegWrite),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_back_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );


    // =========================================================
    // 7. IMMEDIATE GENERATOR
    // =========================================================

    wire [31:0] immediate;

    immediate_generator IMM (
        .instruction(instruction),
        .imm_src(imm_src),
        .immediate(immediate)
    );


    // =========================================================
    // 8. ALU INPUT MUX
    // =========================================================

    wire [31:0] alu_input2;

    mux2x1 ALU_MUX (
        .A(read_data2),
        .B(immediate),
        .Sel(ALUSrc),
        .Y(alu_input2)
    );


    // =========================================================
    // 9. ALU
    // =========================================================

    wire [31:0] alu_result;
    wire         alu_zero;

    alu ALU (
        .A(read_data1),
        .B(alu_input2),
        .ALU_Control(ALU_Control),
        .Result(alu_result),
        .Zero(alu_zero)
    );


    // =========================================================
    // 10. DATA MEMORY
    // =========================================================

    wire [31:0] memory_read_data;

    data_memory DMEM (
        .clk(clk),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .address(alu_result),
        .write_data(read_data2),
        .read_data(memory_read_data)
    );


    // =========================================================
    // 11. WRITE-BACK MUX
    // =========================================================

    mux2x1 WB_MUX (
        .A(alu_result),
        .B(memory_read_data),
        .Sel(MemtoReg),
        .Y(write_back_data)
    );


    // =========================================================
    // 12. PC + 4
    // =========================================================

    wire [31:0] pc_plus_4;

    adder PC_ADDER (
        .A(pc),
        .B(32'd4),
        .Sum(pc_plus_4)
    );


    // =========================================================
    // 13. BRANCH TARGET
    // =========================================================

    wire [31:0] branch_target;

    adder BRANCH_ADDER (
        .A(pc),
        .B(immediate),
        .Sum(branch_target)
    );


    // =========================================================
    // 14. BRANCH UNIT
    // =========================================================

    wire PCSrc;

    branch_unit BU (
        .Branch(Branch),
        .Zero(alu_zero),
        .PCSrc(PCSrc)
    );


    // =========================================================
    // 15. NEXT PC MUX
    // =========================================================

    mux2x1 PC_MUX (
        .A(pc_plus_4),
        .B(branch_target),
        .Sel(PCSrc),
        .Y(pc_next)
    );

endmodule