`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.04.2026 12:12:25
// Design Name: 
// Module Name: half_adder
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


module half_adder(A,B,S,C);
input A,B;
output S,C;
wire l,m,Abar,Bbar;
not n1(Abar, A);
not n2(Bbar, B);
and a1(l,Abar,B);
and a2(m,Bbar,A);
or o1(S,l,m);
and a3(C,A,B);
endmodule
