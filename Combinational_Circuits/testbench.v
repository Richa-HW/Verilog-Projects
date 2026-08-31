`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.04.2026 10:06:12
// Design Name: 
// Module Name: testbench
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module testbench;
reg A_tb;reg B_tb; wire S_tb;wire C_tb;
half_adder uut(.A(A_tb),.B(B_tb),.S(S_tb),.C(C_tb));
initial
begin
$monitor ($time,"A_tb=%b,B_tb=%b,S_tb=%b,C_tb=%b,",A_tb,B_tb,S_tb,C_tb);
#5 A_tb=0;B_tb=0;  //S=0 & C=0
#5 A_tb=0;B_tb=1;  //S=1 & C=0
#5 A_tb=1;B_tb=0;  //S=1 & C=0
#5 A_tb=1;B_tb=1;  //S=0 & C=1
#5 $finish;
end
endmodule
