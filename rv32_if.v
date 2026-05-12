module rv32_if(pcsrc,pc,target_pc,npc,pc4,ins); 
 input [31:0]pc; //programcounter
 input pcsrc; //nextpc(npc)select
 input [31:0] target_pc;
 output[31:0]npc; //nextpc
 output[31:0]pc4; //pc+4
 output[31:0]ins; //instfrominstmem
 mux2x32 next_pc(pc4,target_pc,pcsrc,npc); //npcselect
 cla32 pc_plus4(pc,32'h4,1'b0,pc4); //pc+4
 rv32_ins_mem inst_mem(pc,ins); //instmem
 endmodule

// sửa lại chân connect làm sao để điều khiển bằng boot loader 
