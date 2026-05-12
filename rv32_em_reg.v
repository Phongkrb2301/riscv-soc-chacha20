/* module rv32_em_reg(clk,clrn,ewreg,eresrc,ewmem,ealures,ememdata,erd,eimm,epc4,mwreg,mresrc,mwmem,malures,mmemdata,mrd,mimm,mpc4);
input clk, clrn;
input ewreg;
input [3:0]eresrc;
input ewmem;
input [31:0]ealures;
input [31:0]ememdata;
input [4:0] erd;
input [31:0] eimm;
input [31:0] epc4;

output reg mwreg;
output reg[3:0] mresrc;
output reg mwmem;
output reg[31:0] malures;
output reg[31:0] mmemdata;
output reg[4:0] mrd;
output reg[31:0] mimm;
output reg[31:0] mpc4;

always @(negedge clrn or posedge clk)begin
    if(!clrn)begin
        mwreg <= 0;
        mresrc <= 3'd0;
        mwmem <= 0;
        malures <= 32'd0;
        mmemdata <= 32'd0;
        mrd <= 5'd0;
        mimm <= 32'd0;
        mpc4 <= 32'd0;
    end else begin
        mwreg <= ewreg;
        mresrc <= eresrc;
        mwmem <= ewmem;
        malures <= ealures;
        mmemdata <= ememdata;
        mrd <= erd;
        mimm <= eimm;
        mpc4 <= epc4;
    end
end
endmodule
*/
module rv32_em_reg(
    input             clk,
    input             clrn,
    input             ena,        // NEW: enable để stall

    input             ewreg,
    input      [3:0]  eresrc,
    input             ewmem,
    input      [31:0] ealures,
    input      [31:0] ememdata,
    input      [4:0]  erd,
    input      [31:0] eimm,
    input      [31:0] epc4,

    output reg        mwreg,
    output reg [3:0]  mresrc,
    output reg        mwmem,
    output reg [31:0] malures,
    output reg [31:0] mmemdata,
    output reg [4:0]  mrd,
    output reg [31:0] mimm,
    output reg [31:0] mpc4
);

always @(negedge clrn or posedge clk) begin
    if (!clrn) begin
        mwreg    <= 1'b0;
        mresrc   <= 4'd0;
        mwmem    <= 1'b0;
        malures  <= 32'd0;
        mmemdata <= 32'd0;
        mrd      <= 5'd0;
        mimm     <= 32'd0;
        mpc4     <= 32'd0;
    end
    else if (ena) begin
        mwreg    <= ewreg;
        mresrc   <= eresrc;
        mwmem    <= ewmem;
        malures  <= ealures;
        mmemdata <= ememdata;
        mrd      <= erd;
        mimm     <= eimm;
        mpc4     <= epc4;
    end
end

endmodule