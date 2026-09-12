`timescale 1ns/1ps

module riscv_cpu_tb;

    reg clk;
    reg reset;

    riscv_cpu uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock
    always #5 clk = ~clk;

    // Load program into instruction memory
    initial begin
        uut.IMEM.memory[0] = 32'h00A00093;  // ADDI x1, x0, 10
        uut.IMEM.memory[1] = 32'h01400113;  // ADDI x2, x0, 20
        uut.IMEM.memory[2] = 32'h002081B3;  // ADD  x3, x1, x2
    end

    initial begin

        // Waveform
        $dumpfile("sim/riscv_cpu.vcd");
        $dumpvars(0, riscv_cpu_tb);

        // Initial state
        clk   = 1'b0;
        reset = 1'b1;

        // Reset
        #10;
        reset = 1'b0;

        // Run program
        #100;

        // Display register values
        $display("x1 = %d", uut.RF.registers[1]);
        $display("x2 = %d", uut.RF.registers[2]);
        $display("x3 = %d", uut.RF.registers[3]);

        $finish;
    end

endmodule