`timescale 1ns/1ps

module instruction_memory_tb;

    reg [31:0] address;
    wire [31:0] instruction;

    instruction_memory uut (
        .address(address),
        .instruction(instruction)
    );

    initial begin

        $dumpfile("sim/instruction_memory.vcd");
        $dumpvars(0, instruction_memory_tb);

        // Test address 0
        address = 32'd0;
        #10;

        // Test address 4
        address = 32'd4;
        #10;

        // Test address 8
        address = 32'd8;
        #10;

        // Test address 12
        address = 32'd12;
        #10;

        $finish;

    end

endmodule