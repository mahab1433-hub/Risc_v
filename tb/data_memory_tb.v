`timescale 1ns/1ps

module data_memory_tb;

    reg clk;
    reg MemRead;
    reg MemWrite;

    reg [31:0] address;
    reg [31:0] write_data;

    wire [31:0] read_data;


    data_memory uut (
        .clk(clk),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .address(address),
        .write_data(write_data),
        .read_data(read_data)
    );


    always #5 clk = ~clk;


    initial begin

        $dumpfile("sim/data_memory.vcd");
        $dumpvars(0, data_memory_tb);

        clk = 0;
        MemRead = 0;
        MemWrite = 0;
        address = 0;
        write_data = 0;


        // -------------------------
        // WRITE 100 TO ADDRESS 0
        // -------------------------

        #10;
        MemWrite = 1;
        address = 32'd0;
        write_data = 32'd100;


        #10;
        MemWrite = 0;


        // -------------------------
        // READ ADDRESS 0
        // -------------------------

        #10;
        MemRead = 1;
        address = 32'd0;


        #10;
        MemRead = 0;


        // -------------------------
        // WRITE 200 TO ADDRESS 4
        // -------------------------

        #10;
        MemWrite = 1;
        address = 32'd4;
        write_data = 32'd200;


        #10;
        MemWrite = 0;


        // -------------------------
        // READ ADDRESS 4
        // -------------------------

        #10;
        MemRead = 1;
        address = 32'd4;


        #10;
        MemRead = 0;


        $finish;

    end

endmodule