module data_memory (
    input clk,
    input MemRead,
    input MemWrite,

    input [31:0] address,
    input [31:0] write_data,

    output [31:0] read_data
);

    reg [31:0] memory [0:255];

    // Read operation
    assign read_data = MemRead ? memory[address[9:2]] : 32'd0;

    // Write operation
    always @(posedge clk) begin

        if (MemWrite) begin
            memory[address[9:2]] <= write_data;
        end

    end

endmodule