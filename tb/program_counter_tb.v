`timescale 1ns/1ps

module program_counter_tb;

reg clk;
reg reset;
reg [31:0] pc_next;
wire [31:0] pc;

// DUT
program_counter uut (
    .clk(clk),
    .reset(reset),
    .pc_next(pc_next),
    .pc(pc)
);

// Clock generation
always #5 clk = ~clk;

// Stimulus
initial begin
    $dumpfile("sim/pc_tb.vcd");
    $dumpvars(0, program_counter_tb);
    clk = 0;
    reset = 1;
    pc_next = 32'h00000000;

    #10;
    reset = 0;

    pc_next = 32'h00000004;
    #10;
    $display("PC: %h", pc);

    pc_next = 32'h00000008;
    #10;
    $display("PC: %h", pc);

    pc_next = 32'h0000000C;
    #10;
    $display("PC: %h", pc);

    $finish;
end

endmodule

