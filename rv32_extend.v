module rv32_extend(instr,immsrc,immext);
input[31:0] instr;
input[5:0] immsrc;
output reg [31:0] immext;
always @(*)begin
case(immsrc)
    6'b000001:immext = {{20{instr[31]}}, instr[31:20]};
    6'b000010:immext = {{20{1'b0}}, instr[31:20]};
    6'b000100:immext = {{20{instr[31]}}, instr[31:25],instr[11:7]};
    6'b001000:immext = {{20{instr[31]}}, instr[7],instr[30:25],instr[11:8], 1'b0};
    6'b010000:immext = {{12{instr[31]}}, instr[19:12],instr[20], instr[30:21], 1'b0};
    6'b100000:immext = {instr[31:12],{12{1'b0}}};
    default: immext = 32'd0; // undefined
endcase
end
 endmodule
