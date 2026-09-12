`timescale 1ns/1ps

module branch_unit_tb;

    reg Branch;
    reg Zero;

    wire PCSrc;

    branch_unit uut (
        .Branch(Branch),
        .Zero(Zero),
        .PCSrc(PCSrc)
    );

    initial begin

        $dumpfile("sim/branch_unit.vcd");
        $dumpvars(0, branch_unit_tb);

        // No branch
        Branch = 0;
        Zero = 0;
        #10;

        // Branch instruction but registers not equal
        Branch = 1;
        Zero = 0;
        #10;

        // Branch instruction and registers equal
        Branch = 1;
        Zero = 1;
        #10;

        // No branch even if Zero = 1
        Branch = 0;
        Zero = 1;
        #10;

        $finish;

    end

endmodule