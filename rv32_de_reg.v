/* module rv32_de_reg(clk,clrn,flushe,dwreg,dwmem,djump,dbranch,daluc,dalubsrc,da,db,dpc,drs1,drs2,drd,dimm,dpc4,dresrc,ewreg,ewmem,ejump,ebranch,ealuc,ealubsrc,ea,eb,epc,ers1,ers2,erd,eimm,epc4,eresrc);//ID/EXEpipelineregister
 input clk,clrn; //clockandreset
 input flushe;
 input dwreg;
 input dwmem;
 input djump;
 input dbranch; //inIDstage
 input [3:0]daluc; //alucontrolinIDstage
 input dalubsrc;
 input [31:0]da,db; //aandbinIDstage
 input [31:0]dpc; 
 input [4:0]drs1;
 input [4:0]drs2;
 input [4:0]drd; //registernumberinIDstage
 input [31:0]dimm; //immediateinIDstage
 input [31:0]dpc4; //pc+4inIDstage
 input [3:0]dresrc;

 output reg ewreg;
 output reg ewmem;
 output reg ejump;
 output reg ebranch;
 output reg[3:0]ealuc; //inEXEstage
 output reg ealubsrc;
 output reg[31:0]ea,eb; //aandbinEXEstage
 output reg[31:0]epc;
 output reg[4:0]ers1;
 output reg[4:0]ers2;
 output reg[4:0]erd;
 output reg[31:0]eimm; //immediateinEXEstage
 output reg[31:0]epc4;
 output reg[3:0] eresrc;

 always @(negedge clrn or posedge clk)
 if(!clrn)begin //clear
     ewreg <= 0;
     ewmem <= 0;
     ejump <= 0;
     ebranch <= 0;
     ealuc <= 4'd0;
     ealubsrc <= 0;
     ea <= 32'd0;
     eb <= 32'd0;
     epc <= 32'd0;
     ers1 <= 5'd0;
     ers2 <= 5'd0;
     erd <= 5'd0;
     eimm <= 32'd0;
     epc4 <= 32'd0;
     eresrc <= 3'd0;
 end else if(flushe)begin //clear
     ewreg <= 0;
     ewmem <= 0;
     ejump <= 0;
     ebranch <= 0;
     ealuc <= 4'd0;
     ealubsrc <= 0;
     ea <= 32'd0;
     eb <= 32'd0;
     epc <= 32'd0;
     ers1 <= 5'd0;
     ers2 <= 5'd0;
     erd <= 5'd0;
     eimm <= 32'd0;
     epc4 <= 32'd0;
     eresrc <= 3'd0;
 end else begin //register
     ewreg <= dwreg;
     ewmem <= dwmem;
     ejump <= djump;
     ebranch <= dbranch;
     ealuc <= daluc;
     ealubsrc <= dalubsrc;
     ea <= da;
     eb <= db;
     epc <= dpc;
     ers1 <= drs1;
     ers2 <= drs2;
     erd <= drd;
     eimm <= dimm;
     epc4 <= dpc4;
     eresrc <= dresrc;
 end
 endmodule
 */
 module rv32_de_reg(
    input             clk,
    input             clrn,
    input             flushe,
    input             ena,        // NEW: enable để stall

    input             dwreg,
    input             dwmem,
    input             djump,
    input             dbranch,
    input      [3:0]  daluc,
    input             dalubsrc,
    input      [31:0] da,
    input      [31:0] db,
    input      [31:0] dpc,
    input      [4:0]  drs1,
    input      [4:0]  drs2,
    input      [4:0]  drd,
    input      [31:0] dimm,
    input      [31:0] dpc4,
    input      [3:0]  dresrc,

    output reg        ewreg,
    output reg        ewmem,
    output reg        ejump,
    output reg        ebranch,
    output reg [3:0]  ealuc,
    output reg        ealubsrc,
    output reg [31:0] ea,
    output reg [31:0] eb,
    output reg [31:0] epc,
    output reg [4:0]  ers1,
    output reg [4:0]  ers2,
    output reg [4:0]  erd,
    output reg [31:0] eimm,
    output reg [31:0] epc4,
    output reg [3:0]  eresrc
);

always @(negedge clrn or posedge clk) begin
    if (!clrn) begin
        ewreg    <= 1'b0;
        ewmem    <= 1'b0;
        ejump    <= 1'b0;
        ebranch  <= 1'b0;
        ealuc    <= 4'd0;
        ealubsrc <= 1'b0;
        ea       <= 32'd0;
        eb       <= 32'd0;
        epc      <= 32'd0;
        ers1     <= 5'd0;
        ers2     <= 5'd0;
        erd      <= 5'd0;
        eimm     <= 32'd0;
        epc4     <= 32'd0;
        eresrc   <= 4'd0;
    end
    else if (flushe) begin
        ewreg    <= 1'b0;
        ewmem    <= 1'b0;
        ejump    <= 1'b0;
        ebranch  <= 1'b0;
        ealuc    <= 4'd0;
        ealubsrc <= 1'b0;
        ea       <= 32'd0;
        eb       <= 32'd0;
        epc      <= 32'd0;
        ers1     <= 5'd0;
        ers2     <= 5'd0;
        erd      <= 5'd0;
        eimm     <= 32'd0;
        epc4     <= 32'd0;
        eresrc   <= 4'd0;
    end
    else if (ena) begin
        ewreg    <= dwreg;
        ewmem    <= dwmem;
        ejump    <= djump;
        ebranch  <= dbranch;
        ealuc    <= daluc;
        ealubsrc <= dalubsrc;
        ea       <= da;
        eb       <= db;
        epc      <= dpc;
        ers1     <= drs1;
        ers2     <= drs2;
        erd      <= drd;
        eimm     <= dimm;
        epc4     <= dpc4;
        eresrc   <= dresrc;
    end
end

endmodule
