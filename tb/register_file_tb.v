`timescale 1ns/1ps

module tb_register_file;

    reg clk;
    reg reset;
    reg we;

    reg [4:0] rs1;
    reg [4:0] rs2;
    reg [4:0] rd;

    reg [31:0] write_data;

    wire [31:0] read_data1;
    wire [31:0] read_data2;


    // Instantiate Register File
    register_file uut (
        .clk(clk),
        .reset(reset),
        .we(we),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );


    // Clock generation
    always #5 clk = ~clk;


    initial begin

        // Waveform
        $dumpfile("sim/register_file.vcd");
        $dumpvars(0, tb_register_file);


        // Initial values
        clk = 0;
        reset = 1;
        we = 0;
        rs1 = 0;
        rs2 = 0;
        rd = 0;
        write_data = 0;


        // Reset
        #10;
        reset = 0;


        // Write 100 into x1
        #10;
        we = 1;
        rd = 5'd1;
        write_data = 32'd100;


        // Write 200 into x2
        #10;
        rd = 5'd2;
        write_data = 32'd200;


        // Stop writing
        #10;
        we = 0;


        // Read x1 and x2
        rs1 = 5'd1;
        rs2 = 5'd2;


        #10;


        // Try to write 999 into x0
        we = 1;
        rd = 5'd0;
        write_data = 32'd999;


        #10;

        we = 0;

        #10;

        $finish;

    end

endmodule