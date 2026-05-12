 module addsub32(a,b,sub,s); //32-bitadder/subtracter
 input [31:0]a,b; //inputs:a,b
 input sub; //sub==1:s=a-b
 //sub==0:s=a+b
 output[31:0]s; //outputsums
 //sub==1: a- b = a + (-b)=a+not(b)+1=a+(bxorsub)+sub
 //sub==0: a + b = a + b =a + b +0=a+(bxorsub)+sub
 wire [31:0]b_xor_sub=b^{32{sub}}; //(bxorsub)
 //cla32 (a,b, ci, s);
 cla32 as32(a,b_xor_sub,sub,s); //b:(bxorsub);ci:sub
 endmodule
