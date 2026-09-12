module branch_unit (
    input        Branch,
    input        Zero,
    output       PCSrc
);

    assign PCSrc = Branch & Zero;

endmodule