module register_file (
    input clk,
    input reset,
    input we,                    // Write Enable

    input [4:0] rs1,             // Read register 1
    input [4:0] rs2,             // Read register 2
    input [4:0] rd,              // Destination register

    input [31:0] write_data,     // Data to write

    output [31:0] read_data1,    // Data from rs1
    output [31:0] read_data2     // Data from rs2
);

    // 32 registers, each 32 bits wide
    reg [31:0] registers [0:31];

    integer i;
    // Write operation and reset
    always @(posedge clk or posedge reset) begin

        if (reset) begin

            // Reset all 32 registers to zero
            for (i = 0; i < 32; i = i + 1) begin
                registers[i] <= 32'd0;
            end

        end
        else if (we && (rd != 5'd0)) begin

            // Write data into selected register
            registers[rd] <= write_data;

        end
    end

    // Read ports
    assign read_data1 = registers[rs1];
    assign read_data2 = registers[rs2];

endmodule