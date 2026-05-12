 module cla_32(a,b,c_in,g_out,p_out,s); //32-bitcarrylookaheadadder
 input [31:0]a,b; //inputs: a,b
 input c_in; //input: carry_in
 output g_out,p_out; //outputs:g,p
 output[31:0]s; //output: sum
 wire [1:0]g,p; //internalwires
 wire c_out; //internalwire
 cla_16 a0(a[15:0],b[15:0],c_in,g[0],p[0],s[15:0]); //+bits0-15
 cla_16 a1(a[31:16],b[31:16],c_out,g[1],p[1],s[31:16]); //+bits16-31
 gp gp0(g,p,c_in,g_out,p_out,c_out);
 endmodule
