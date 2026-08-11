module tb_alu;
    reg [31:0] A;
    reg [31:0] B;
    reg [2:0] ALU_Control;
    wire [31:0] Result;
    wire Zero;

alu uut (
    .A(A),
    .B(B),
    .ALU_Control(ALU_Control),
    .Result(Result),
    .Zero(Zero)
);
   initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu);
    //ADD
     A=10;
     B=20;
     ALU_Control=3'b000;
     #10

    //SUB
    A=20;
    B=10;
    ALU_Control=3'b001;
    #10         

    // AND
    A = 12;
    B = 10;
    ALU_Control = 3'b010;
    #10;

    // OR
    A = 12;
    B = 10;
    ALU_Control = 3'b011;
    #10;

    // XOR
    A = 15;
    B = 10;
    ALU_Control = 3'b100;
    #10;

    // SLT
    A = 15;
    B = 25;
    ALU_Control = 3'b101;
    #10;

    $finish;

end
endmodule