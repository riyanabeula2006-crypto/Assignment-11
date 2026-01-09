`timescale 1ns/1ps

module tb_program_counter;
reg clk;
reg rst;
reg pc_src;    
reg [31:0] pc_target;
wire [31:0] pc;

program_counter dut(.clk(clk),.rst(rst),.pc_src(pc_src),.pc_target(pc_target),.pc(pc));

always #5 clk = ~clk;
initial begin
clk = 0;
rst = 1;
pc_src = 0;
pc_target = 32'd0;
#10;
rst = 0;
#20;
pc_src = 1;
pc_target = 32'd100;
#10;
pc_src = 0;
#30;
pc_src = 1;
pc_target = 32'd200;
#10;
pc_src = 0;
#20;
$stop;  
end

endmodule
