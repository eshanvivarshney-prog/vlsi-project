`timescale 1ns/1ps
module simd8_tb;
reg [7:0] a,b; reg cin,mode; wire [7:0] sum; wire cout_low,cout;
reg [4:0] lo,hi; reg [8:0] full;
integer i,j,k,m,errors;
simd8 dut(a,b,cin,mode,sum,cout_low,cout);
initial begin
errors=0;
// Directed waveform examples first
 a=8'hFF; b=0; cin=0; mode=0; #20; cin=1; #20; mode=1; #20;
 a=8'h0F; b=8'h01; cin=0; mode=0; #20; mode=1; #20;
for(m=0;m<2;m=m+1) for(i=0;i<256;i=i+1) for(j=0;j<256;j=j+1) for(k=0;k<2;k=k+1) begin
 a=i; b=j; cin=k; mode=m;
 lo={1'b0,a[3:0]}+{1'b0,b[3:0]}+cin;
 hi={1'b0,a[7:4]}+{1'b0,b[7:4]};
 full=i+j+k; #10;
 if(mode==0) begin if({cout,sum} !== full || cout_low !== lo[4]) errors=errors+1; end
 else begin if({cout,sum[7:4]} !== hi || {cout_low,sum[3:0]} !== lo) errors=errors+1; end
end
$display("SIMD: 262144 cases, errors=%0d",errors); $finish;
end
endmodule
