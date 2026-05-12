module mux2x32(a0,a1,s,y); //multiplexer,32bits
 input [31:0]a0,a1; //inputs,32bits
 input s; //input, 1bit
 output[31:0]y; //output,32bits
 assign y = s ? a1 : a0; //if(s==1)y=a1;elsey=a0;
 endmodule
