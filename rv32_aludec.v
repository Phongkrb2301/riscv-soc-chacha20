module rv32_aludec(aluop,funct3,funct7,aluc);
input [4:0] aluop;
input [2:0] funct3;
input funct7;
output reg [3:0]aluc;

always @(*)begin
    case(aluop)
        5'b00001:begin //R_type
            case(funct3)
                3'b000:begin
                    case(funct7)
                        1'b0:aluc = 4'b0000;//ADD
                        1'b1:aluc = 4'b0001;//SUB
                    endcase
                end
                3'b001:aluc = 4'b0010;//SLL
                3'b010:aluc = 4'b0011;//SLT 
                3'b011:aluc = 4'b0100;//SLTU
                3'b100:aluc = 4'b0101;//XOR 
                3'b101:begin
                    case(funct7)
                        1'b0:aluc = 4'b0110;//SRL
                        1'b1:aluc = 4'b0111;//SRA
                    endcase
                end
                3'b110:aluc = 4'b1000;//OR
                3'b111:aluc = 4'b1001;//AND 
            endcase
        end
        5'b00010:begin //I_type
            case(funct3)
                3'b000:aluc = 4'b0000;//ADDI
                3'b001:aluc = 4'b0010;//SLLI
                3'b010:aluc = 4'b0011;//SLTI 
                3'b011:aluc = 4'b0100;//SLTIU
                3'b100:aluc = 4'b0101;//XORI 
                3'b101:begin
                    case(funct7)
                        1'b0:aluc = 4'b0110;//SRLI
                        1'b1:aluc = 4'b0111;//SRAI
                    endcase
                end
                3'b110:aluc = 4'b1000;//ORI
                3'b111:aluc = 4'b1001;//ANDI 
            endcase
        end
        5'b00100:begin
            case(funct3)
                3'b000:aluc = 4'b1010;//BEQ
                3'b001:aluc = 4'b1011;//BNE
                3'b100:aluc = 4'b1100;//BLT
                3'b101:aluc = 4'b1101;//BGE
                3'b110:aluc = 4'b1110;//BLTU
                3'b111:aluc = 4'b1111;//BGEU
            endcase
        end
        5'b01000:begin
            aluc = 4'b0000;
        end
        5'b10000:begin
            aluc = 4'b0000;
        end
    endcase
end
endmodule
