 module cla_16(a,b,c_in,g_out,p_out,s); //16-bitcarrylookaheadadder
 input [15:0]a,b; //inputs: a,b
 input c_in; //input: carry_in
 output g_out,p_out; //outputs:g,p
 output[15:0]s; //output: sum
 wire [1:0]g,p; //internalwires
 wire c_out; //internalwire
 cla_8 a0(a[7:0],b[7:0],c_in,g[0],p[0],s[7:0]); //addonbits0-7
 cla_8 a1(a[15:8],b[15:8],c_out,g[1],p[1],s[15:8]);//addonbits8-15
 gp gp0(g,p,c_in,g_out,p_out,c_out); //higherlevelg,p
 endmodule
