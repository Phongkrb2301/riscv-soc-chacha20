module add(a,b,c,g,p,s); //adderandg,p
    input a,b,c; //inputs: a,b,c;
    output g,p, s; //outputs:g,p,s;
    assign s =a^b^c; //output:sumofinputs
    assign g =a & b; //output: carrygenerator
    assign p =a | b; //output:carrypropagator
endmodule
