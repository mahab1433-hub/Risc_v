module instruction_memory (
    input  [31:0] address,
    output [31:0] instruction
);

    reg [31:0] memory [0:255];

    // Word-aligned instruction address
    assign instruction = memory[address[9:2]];

endmodule