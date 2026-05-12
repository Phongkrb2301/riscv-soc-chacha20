module rv32_id(clk,clrn,dpc,instD,wdi,wrd,wwreg,wreg,resrc,wmem,jump,branch,aluc,alubsrc,dimm,a,b,rs1,rs2,rd);//IDstage
 input clk,clrn; //clock and reset
 input [31:0]dpc; //pc in ID
 input [31:0]instD; //inst in ID
 input [31:0]wdi; //data in WB
 input [4:0]wrd; //addr in WB
 input wwreg; //write regfile in WB

 output wreg; //write regfile
 output [3:0]resrc;
 output wmem; //write memory
 output jump; //inst is jal or jalr
 output branch; //inst is branch
 output [3:0]aluc; //alu control
 output alubsrc; //alu input b is imm
 output[31:0]dimm; //32-bit immediate
 output[31:0]a,b; //regfile outputs
 output[4:0]rs1; //rs1
 output[4:0]rs2; //rs2
 output[4:0]rd ; //rd

 wire [6:0]op = instD[6:0]; //op
 wire [6:0]func7= instD[31:25]; //func7
 wire [2:0]func3= instD[14:12]; //func3
 wire [5:0]sext; //sign extend
 wire [4:0] aluop;
 assign rs1 = instD[19:15];
 assign rs2 = instD[24:20];
 assign rd = instD[11:7];
 rv32_idcu cu(op,func7,func3,wreg,resrc,wmem,jump,branch,aluop,alubsrc,sext);
 rv32_extend extnd(instD,sext,dimm);
 rv32_aludec aludec(aluop,func3,func7[5],aluc);
 rv32_regfile r_f(rs1,rs2,wdi,wrd,wwreg,~clk,clrn,a,b);//registerfile
 
 endmodule
