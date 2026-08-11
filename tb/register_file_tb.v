module register_file_tb;
reg clk;
reg reset;
reg [4:0] rs1;
reg [4:0] rs2;
reg [4:0] rd;
reg [4:0] write_data;
reg we;
wire [31:0]