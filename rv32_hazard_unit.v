module rv32_hazard_unit (drs1,drs2,ers1,ers2,erd,epcsrc,resrc_0,mrd,wrd,mwreg,wwreg,fwda,fwdb,lwstall,stallf,stalld,flushd,flushe);
input [4:0]drs1,drs2; 
input [4:0]ers1,ers2,erd;
input epcsrc;
input resrc_0;
input [4:0]mrd,wrd;
input mwreg,wwreg;

output reg[1:0]fwda;
output reg[1:0]fwdb;
output lwstall;
output stallf,stalld;
output flushd,flushe;

always @(ers1,mrd,wrd,mwreg,wwreg,fwda)begin
    if((ers1 == mrd) & mwreg & (ers1 != 0)) fwda = 2'b10; 
    else if((ers1 == wrd) & wwreg & (ers1 != 0)) fwda = 2'b01; 
    else fwda = 2'b00;
end
always @(ers2,mrd,wrd,mwreg,wwreg,fwdb)begin
    if((ers2 == mrd) & mwreg & (ers2 != 0)) fwdb = 2'b10; 
    else if((ers2 == wrd) & wwreg & (ers2 != 0)) fwdb = 2'b01; 
    else fwdb = 2'b00;
end
assign lwstall = resrc_0 & ((drs1 == erd) | (drs2 == erd));
assign stallf = lwstall;
assign stalld = lwstall;
assign flushd = epcsrc;
assign flushe = lwstall | epcsrc;
endmodule
