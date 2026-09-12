module alu_control (
    input  [1:0] ALUOp,
    input  [2:0] funct3,
    input        funct7_bit5,

    output reg [2:0] ALU_Control
);

always @(*) begin

    case (ALUOp)

        // Load / Store
        2'b00: begin
            ALU_Control = 3'b000;       // ADD
        end

        // Branch
        2'b01: begin
            ALU_Control = 3'b001;       // SUB
        end

        // R-type
        2'b10: begin

            case (funct3)

                3'b000: begin
                    if (funct7_bit5)
                        ALU_Control = 3'b001;   // SUB
                    else
                        ALU_Control = 3'b000;   // ADD
                end

                3'b111: ALU_Control = 3'b010; // AND
                3'b110: ALU_Control = 3'b011; // OR
                3'b100: ALU_Control = 3'b100; // XOR
                3'b010: ALU_Control = 3'b101; // SLT

                default: ALU_Control = 3'b000;

            endcase
        end

        // I-type ALU
        2'b11: begin

            case (funct3)

                3'b000: ALU_Control = 3'b000; // ADDI
                3'b111: ALU_Control = 3'b010; // ANDI
                3'b110: ALU_Control = 3'b011; // ORI
                3'b100: ALU_Control = 3'b100; // XORI
                3'b010: ALU_Control = 3'b101; // SLTI

                default: ALU_Control = 3'b000;

            endcase
        end

        default: ALU_Control = 3'b000;

    endcase

end

endmodule