 module dffe32(d,clk,clrn,e,q); //a32-bitregister
 input [31:0]d; //inputd
 input e; //e:enable
 input clk,clrn; //clockandreset
 output reg [31:0]q; //outputq
 always@(negedge clrn or posedge clk)begin
    if(!clrn) q<=0; //q=0ifreset
    else if(e)q<=d; //savedifenabled
 end
 endmodule
