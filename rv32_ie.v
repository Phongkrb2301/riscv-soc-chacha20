module rv32_ie (ealuc,ealubsrc,ea,eb,epc,eimm,mdi,wb_res,ejump,ebranch,fwda,fwdb,ealures,ememdata,epctarget,epcsrc);
input [3:0]ealuc;
input ealubsrc;
input [31:0]ea;
input [31:0]eb;
input [31:0]epc;
input [31:0]eimm;
input [31:0] mdi;
input [31:0] wb_res;
input ejump,ebranch;
input [1:0] fwda;
input [1:0] fwdb;

output [31:0]ealures;
output [31:0]ememdata;
output [31:0] epctarget;
output epcsrc;

wire [31:0] alua;
wire [31:0] alub;
wire [31:0] alub_tmp;
wire ezero;

assign ememdata = alub_tmp;
mux3x32 mux3_1(ea,wb_res,mdi,fwda,alua);
mux3x32 mux3_2(eb,wb_res,mdi,fwdb,alub_tmp);
mux2x32 mux2(alub_tmp,eimm,ealubsrc,alub);
cla32 adder(epc,eimm,1'b0,epctarget);
rv32_alu alu(alua,alub,ealuc,ealures,ezero);
assign epcsrc = ejump|(ebranch & ezero);
endmodule 
