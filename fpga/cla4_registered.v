module cla4_registered(input clk,input [3:0] a,b,input cin,output reg [3:0] sum,output reg cout);
reg [3:0] ar,br; reg cr; wire [3:0] s; wire co;
cla4 core(ar,br,cr,s,co);
always @(posedge clk) begin ar<=a; br<=b; cr<=cin; sum<=s; cout<=co; end
endmodule
