module rv32_data_mem(clk,dataout,datain,addr,we);//datamemory,ram
 input clk; //clock
 input [31:0]addr; //ramaddress
 input [31:0]datain; //datain(tomemory)
 input we; //writeenable
 output[31:0]dataout; //dataout(frommemory)
 reg [31:0]ram[0:31]; //ramcells:32words*32bits
 assign dataout=ram[addr[6:2]]; //use5-bitwordaddress
 always @(posedge clk)begin
 if(we)ram[addr[6:2]]= datain; //writeram
 end
 integer i;
 initial begin //raminitialization
 for(i=0;i<32;i=i+1) ram[i]=0;
 //ram[word_addr]=data //(byte_addr)itemindataarray
 ram[5'h14]=32'h000000a3; //(50)data[0] 0+ a3= a3
 ram[5'h15]=32'h00000027; //(54)data[1] a3+ 27= ca
 ram[5'h16]=32'h00000079; //(58)data[2] ca+ 79=143
 ram[5'h17]=32'h00000115; //(5c)data[3]143+115=258
 end
 endmodule
