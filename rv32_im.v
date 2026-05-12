module rv32_im(we,addr,datain,clk,dataout); //MEMstage
 input clk; //clock
 input [31:0]addr; //address
 input [31:0]datain; //datain(tomem)
 input we; //memorywrite
 output[31:0]dataout; //dataout(frommem)
 rv32_data_mem dmem(clk,dataout,datain,addr,we); //datamemory
 endmodule
