module mux3x32(a0,a1,a2,s,y);//4-to-1multiplexer,32-bit
 input [31:0]a0,a1,a2;//inputs,32bits
 input [1:0]s; //input, 2bits
 output[31:0]y; //output,32bits
 function [31:0]select; //functionname(=returnvalue,32bits)
    input[31:0]a0,a1,a2;//noticetheorderoftheinputarguments
    input [1:0]s; //noticetheorderoftheinputarguments
    case(s) //cases:
        2'b00:select=a0; //if(s==0)returnvalue=a0
        2'b01:select=a1; //if(s==1)returnvalue=a1
        2'b10:select=a2; //if (s==2)returnvalue=a2
        default:select=a0;
    endcase
 endfunction
 assign y= select(a0,a1,a2,s); //callthefunctionwithparameters
 endmodule
