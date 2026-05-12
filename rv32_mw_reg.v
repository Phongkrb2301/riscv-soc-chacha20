/* module rv32_mw_reg(clk,clrn,mwreg,mresrc,malures,mdo,mrd,mimm,mpc4,wwreg,wresrc,walures,wdo,wrd,wimm,wpc4);
input clk, clrn;
input mwreg;
input [3:0]mresrc;
input [31:0] malures;
input [31:0] mdo;
input [4:0] mrd;
input [31:0] mimm;
input [31:0] mpc4;

output reg wwreg;
output reg[3:0]wresrc;
output reg[31:0] walures;
output reg[31:0] wdo;
output reg[4:0] wrd;
output reg[31:0] wimm;
output reg[31:0] wpc4;
always @(negedge clrn or posedge clk)begin
    if(!clrn)begin
        wwreg <= 0;
        wresrc <= 4'd0;
        walures <= 32'd0;
        wdo <= 32'd0;
        wrd <= 5'd0;
        wimm <= 32'd0;
        wpc4 <= 32'd0;
    end else begin
        wwreg <= mwreg;
        wresrc <= mresrc;
        walures <= malures;
        wdo <= mdo;
        wrd <= mrd;
        wimm <= mimm;
        wpc4 <= mpc4;
    end
end
endmodule
*/
module rv32_mw_reg(
    clk, clrn, ena,
    mwreg, mresrc, malures, mdo, mrd, mimm, mpc4,
    wwreg, wresrc, walures, wdo, wrd, wimm, wpc4
);
input clk, clrn;
input ena;
input mwreg;
input [3:0] mresrc;
input [31:0] malures;
input [31:0] mdo;
input [4:0] mrd;
input [31:0] mimm;
input [31:0] mpc4;

output reg wwreg;
output reg [3:0] wresrc;
output reg [31:0] walures;
output reg [31:0] wdo;
output reg [4:0] wrd;
output reg [31:0] wimm;
output reg [31:0] wpc4;

always @(negedge clrn or posedge clk) begin
    if (!clrn) begin
        wwreg   <= 1'b0;
        wresrc  <= 4'd0;
        walures <= 32'd0;
        wdo     <= 32'd0;
        wrd     <= 5'd0;
        wimm    <= 32'd0;
        wpc4    <= 32'd0;
    end
    else if (ena) begin
        wwreg   <= mwreg;
        wresrc  <= mresrc;
        walures <= malures;
        wdo     <= mdo;
        wrd     <= mrd;
        wimm    <= mimm;
        wpc4    <= mpc4;
    end
end

endmodule
