module simd8(input [7:0] a,b,input cin,mode,output [7:0] sum,output cout_low,cout);
wire cmid;
cla4 lo(a[3:0],b[3:0],cin,sum[3:0],cout_low);
assign cmid=cout_low & ~mode;
cla4 hi(a[7:4],b[7:4],cmid,sum[7:4],cout);
endmodule
