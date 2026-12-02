`timescale 1ns/1ps
module cla4_tb;
reg [3:0] a,b; reg cin; wire [3:0] sum; wire cout;
reg [4:0] expected; integer i,j,k,errors;
cla4 dut(a,b,cin,sum,cout);
initial begin
errors=0;
for(i=0;i<16;i=i+1) for(j=0;j<16;j=j+1) for(k=0;k<2;k=k+1) begin
 a=i; b=j; cin=k; expected=i+j+k; #10;
 if({cout,sum} !== expected) errors=errors+1;
end
$display("CLA: 512 cases, errors=%0d",errors); $finish;
end
endmodule
