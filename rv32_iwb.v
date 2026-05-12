module rv32_iwb(walures,mdo,wpc4,wimm,wresrc,wdo);
input [31:0] walures,mdo,wpc4,wimm;
input [3:0] wresrc;
output [31:0] wdo;
mux4x32 mux_wb(walures,mdo,wpc4,wimm,wresrc,wdo);
endmodule
