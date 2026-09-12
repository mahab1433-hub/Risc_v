module control_unit (
    input  [6:0] opcode,

    output reg RegWrite,
    output reg ALUSrc,
    output reg MemRead,
    output reg MemWrite,
    output reg MemtoReg,
    output reg Branch,
    output reg [1:0] ALUOp,
    output reg [2:0] imm_src
);

always @(*) begin

    // Default values
    RegWrite = 1'b0;
    ALUSrc   = 1'b0;
    MemRead  = 1'b0;
    MemWrite = 1'b0;
    MemtoReg = 1'b0;
    Branch   = 1'b0;
    ALUOp    = 2'b00;
    imm_src  = 3'b000;

    case (opcode)

        // R-type
        7'b0110011: begin
            RegWrite = 1'b1;
            ALUSrc   = 1'b0;
            ALUOp    = 2'b10;
        end

        // I-type ALU
        // ADDI, ANDI, ORI, XORI, SLTI
        7'b0010011: begin
            RegWrite = 1'b1;
            ALUSrc   = 1'b1;
            ALUOp    = 2'b11;
            imm_src  = 3'b000;
        end

        // Load Word (LW)
        7'b0000011: begin
            RegWrite = 1'b1;
            ALUSrc   = 1'b1;
            MemRead  = 1'b1;
            MemtoReg = 1'b1;
            ALUOp    = 2'b00;
            imm_src  = 3'b000;
        end

        // Store Word (SW)
        7'b0100011: begin
            ALUSrc   = 1'b1;
            MemWrite = 1'b1;
            ALUOp    = 2'b00;
            imm_src  = 3'b001;
        end

        // Branch Equal (BEQ)
        7'b1100011: begin
            Branch = 1'b1;
            ALUSrc = 1'b0;
            ALUOp  = 2'b01;
            imm_src = 3'b010;
        end

        // Invalid instruction
        default: begin
            RegWrite = 1'b0;
            ALUSrc   = 1'b0;
            MemRead  = 1'b0;
            MemWrite = 1'b0;
            MemtoReg = 1'b0;
            Branch   = 1'b0;
            ALUOp    = 2'b00;
            imm_src  = 3'b000;
        end

    endcase
end

endmodule