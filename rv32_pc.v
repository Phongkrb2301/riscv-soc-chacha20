module rv32_pc(npc,wpc,clk,clrn,pc);
    input clk,clrn; //clock and reset
    input wpc; //pc write enable
    input [31:0]npc; //next pc
    output[31:0]pc; //program counter
    dffe32 prog_cntr(npc,clk,clrn,!wpc,pc); //programcounter
endmodule
