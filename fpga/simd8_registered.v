module simd8_registered(input clk,input [7:0] a,b,input cin,mode,output reg [7:0] sum,output reg cout_low,cout);
reg [7:0] ar,br; reg cr,mr; wire [7:0] s; wire cl,ch;
simd8 core(ar,br,cr,mr,s,cl,ch);
always @(posedge clk) begin ar<=a; br<=b; cr<=cin; mr<=mode; sum<=s; cout_low<=cl; cout<=ch; end
endmodule
