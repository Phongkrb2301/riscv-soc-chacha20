module rv32_fd_reg(pc4,pc,instF,stall,flushd,clk,clrn,dpc4,dpc,instD); //IF/IDpipelineregister
 input clk,clrn; //clockandreset
 input flushd;
 input stall; //writeenable
 input [31:0]pc4; //pc+4inIFstage
 input [31:0]pc; //instructioninIFstage
 input [31:0]instF; //instructioninIFstage

 output[31:0]dpc4; //pc+4inIDstage
 output[31:0]dpc; //pc+4inIDstage
 output[31:0]instD; //instructioninIDstage
 dffe32_f pc_current(pc,clk,clrn,stall,flushd,dpc);
 dffe32_f pc_plus4(pc4,clk,clrn,stall,flushd,dpc4); //pc+4 register
 dffe32_f instruct(instF,clk,clrn,stall,flushd,instD); //inst register
 endmodule
