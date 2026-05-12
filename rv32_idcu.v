 /* module rv32_idcu(op,func7,func3,wreg,resrc,wmem,jump,branch,aluop,alubsrc,sext);//control unit in ID stage
 input [6:0]op,func7; //op and func fields ininstruction
 input [2:0] func3;

 output wreg; //register file write enable
 output [3:0]resrc;
 output wmem; //memory write
 output jump;
 output branch;
 output [4:0]aluop; //alucontrol
 output alubsrc; //alu input bis an immediate
 output [5:0]sext; //sign extend
 //instruction decode
 wire rtype,i_add,i_sub,i_and,i_or,i_xor,i_sll,i_srl,i_sra;
 wire itype,i_addi,i_andi,i_ori,i_xori,i_lw,i_sw,i_beq,i_bne,i_lui,i_jal,i_jalr,i_srli;
 wire btype,ltype,stype;

 and(rtype,~op[6],op[5],op[4],~op[3],~op[2],op[1],op[0]); //rformat
 and(itype,~op[6],~op[5],op[4],~op[3],~op[2],op[1],op[0]); //iformat
 and(ltype,~op[6],~op[5],~op[4],~op[3],~op[2],op[1],op[0]); //lformat
 and(btype,op[6],op[5],~op[4],~op[3],~op[2],op[1],op[0]); //bformat
 and(stype,~op[6],op[5],~op[4],~op[3],~op[2],op[1],op[0]); //sformat

 and(i_add,rtype,~func3[2],~func3[1],~func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_sub,rtype,~func3[2],~func3[1],~func3[0],~func7[6],func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_sll,rtype,~func3[2],~func3[1],func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_slt,rtype,~func3[2],func3[1],~func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_sltu,rtype,~func3[2],func3[1],func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_xor,rtype,func3[2],~func3[1],~func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_srl,rtype,func3[2],~func3[1],func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_sra,rtype,func3[2],~func3[1],func3[0],~func7[6],func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_or,rtype,func3[2],func3[1],~func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_and,rtype,func3[2],func3[1],func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);

 and(i_addi,itype,~func3[2],~func3[1],~func3[0]);
 and(i_slli,itype,~func3[2],~func3[1],func3[0]);
 and(i_slti,itype,~func3[2],func3[1],~func3[0]);
 and(i_sltiu,itype,~func3[2],func3[1],func3[0]);
 and(i_xori,itype,func3[2],~func3[1],func3[0]);
 and(i_srli,itype,func3[2],~func3[1],func3[0],~func7[6],~func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_srai,itype,func3[2],~func3[1],~func3[0],~func7[6],func7[5],~func7[4],~func7[3],~func7[2],~func7[1],~func7[0]);
 and(i_ori,itype,func3[2],func3[1],~func3[0]);
 and(i_andi,itype,func3[2],func3[1],func3[0]);

 and(i_lw,~op[6],~op[5],~op[4],~op[3],~op[2],op[1],op[0],~func3[2],func3[1],~func3[0]);
 and(i_sw,~op[6],op[5],~op[4],~op[3],~op[2],op[1],op[0],~func3[2],func3[1],~func3[0]);
 and(i_beq,btype,~func3[2],~func3[1],~func3[0]);
 and(i_bne,btype,~func3[2],~func3[1],func3[0]);
 and(i_blt,btype,func3[2],~func3[1],~func3[0]);
 and(i_bge,btype,func3[2],~func3[1],func3[0]);
 and(i_bltu,btype,func3[2],func3[1],~func3[0]);
 and(i_bgeu,btype,func3[2],func3[1],func3[0]);

 and(i_lui,~op[6],op[5],op[4],~op[3],op[2],op[1],op[0]);
 and(i_jalr,op[6],op[5],~op[4],~op[3],op[2],op[1],op[0]); //jformat
 and(i_jal,op[6],op[5],~op[4],op[3],op[2],op[1],op[0]);
 //instructions that users
 wire i_rs1 =i_add|i_sub|i_and|i_or |i_xor|i_jalr |i_addi|i_andi|i_ori|i_xori |i_lw |i_sw |i_beq|i_bne;
 //instructions that usert
 wire i_rs2 = i_add|i_sub|i_and|i_or|i_xor|i_sll|i_srl |i_sra |i_sw|i_beq|i_bne;
 //pipeline stall caused by data dependency with lw instruction
  
 //control signals
 assign wreg = i_add|i_sub|i_sll|i_slt|i_sltu|i_xor|i_srl|i_sra|i_or|i_and|i_addi|i_slli|i_slti|i_sltiu|i_xori|i_srli|i_srai|i_ori|i_andi|i_lw|i_jal|i_jalr|i_lui;
 assign wmem = i_sw;
 assign alubsrc = i_addi|i_slli|i_slti|i_sltiu|i_xori|i_xori|i_srli|i_srai|i_ori|i_andi|i_sw|i_lw;

 assign sext[5] = i_lui;
 assign sext[4] = i_jalr|i_jal;
 assign sext[3] = i_beq|i_bne|i_blt|i_bge|i_bltu|i_bgeu;
 assign sext[2] = i_sw;
 assign sext[1] = i_slli|i_sltiu|i_srli|i_srai;
 assign sext[0] = i_addi|i_slti|i_xori|i_ori|i_andi|i_lw;

 assign aluop[4] = stype;
 assign aluop[3] = ltype;
 assign aluop[2] = btype;
 assign aluop[1] = itype;
 assign aluop[0] = rtype;

 assign jump = i_jalr|i_jal;
 assign branch = i_beq|i_bne|i_blt|i_bge|i_bltu|i_bgeu;

 assign resrc[3] = i_lui;
 assign resrc[2] = i_jal|i_jalr;
 assign resrc[1] = i_lw;
 assign resrc[0] = i_add|i_sub|i_sll|i_slt|i_sltu|i_xor|i_srl|i_sra|i_or|i_and|i_addi|i_slli|i_slti|i_xori|i_srli|i_srai|i_ori|i_andi; 
 endmodule */
 
 module rv32_idcu(
    input  [6:0] op,
    input  [6:0] func7,
    input  [2:0] func3,

    output       wreg,       // register file write enable
    output [3:0] resrc,      // write-back source select
    output       wmem,       // memory write enable
    output       jump,       // jump instruction
    output       branch,     // branch instruction
    output [4:0] aluop,      // ALU operation class
    output       alubsrc,    // ALU B input is immediate
    output [5:0] sext        // immediate extension type
);

    //==================================================
    // Instruction type decode by opcode
    //==================================================
    wire rtype;
    wire itype;
    wire ltype;
    wire stype;
    wire btype;
    wire utype_lui;
    wire jtype_jal;
    wire itype_jalr;

    assign rtype      = (op == 7'b0110011); // R-type
    assign itype      = (op == 7'b0010011); // I-type arithmetic
    assign ltype      = (op == 7'b0000011); // Load
    assign stype      = (op == 7'b0100011); // Store
    assign btype      = (op == 7'b1100011); // Branch
    assign utype_lui  = (op == 7'b0110111); // LUI
    assign jtype_jal  = (op == 7'b1101111); // JAL
    assign itype_jalr = (op == 7'b1100111); // JALR

    //==================================================
    // R-type instructions
    //==================================================
    wire i_add, i_sub, i_sll, i_slt, i_sltu;
    wire i_xor, i_srl, i_sra, i_or, i_and;

    assign i_add  = rtype && (func3 == 3'b000) && (func7 == 7'b0000000);
    assign i_sub  = rtype && (func3 == 3'b000) && (func7 == 7'b0100000);
    assign i_sll  = rtype && (func3 == 3'b001) && (func7 == 7'b0000000);
    assign i_slt  = rtype && (func3 == 3'b010) && (func7 == 7'b0000000);
    assign i_sltu = rtype && (func3 == 3'b011) && (func7 == 7'b0000000);
    assign i_xor  = rtype && (func3 == 3'b100) && (func7 == 7'b0000000);
    assign i_srl  = rtype && (func3 == 3'b101) && (func7 == 7'b0000000);
    assign i_sra  = rtype && (func3 == 3'b101) && (func7 == 7'b0100000);
    assign i_or   = rtype && (func3 == 3'b110) && (func7 == 7'b0000000);
    assign i_and  = rtype && (func3 == 3'b111) && (func7 == 7'b0000000);

    //==================================================
    // I-type arithmetic instructions
    //==================================================
    wire i_addi, i_slli, i_slti, i_sltiu;
    wire i_xori, i_srli, i_srai, i_ori, i_andi;

    assign i_addi  = itype && (func3 == 3'b000);
    assign i_slli  = itype && (func3 == 3'b001) && (func7 == 7'b0000000);
    assign i_slti  = itype && (func3 == 3'b010);
    assign i_sltiu = itype && (func3 == 3'b011);
    assign i_xori  = itype && (func3 == 3'b100);
    assign i_srli  = itype && (func3 == 3'b101) && (func7 == 7'b0000000);
    assign i_srai  = itype && (func3 == 3'b101) && (func7 == 7'b0100000);
    assign i_ori   = itype && (func3 == 3'b110);
    assign i_andi  = itype && (func3 == 3'b111);

    //==================================================
    // Load / Store
    //==================================================
    wire i_lw, i_sw;

    assign i_lw = ltype && (func3 == 3'b010);
    assign i_sw = stype && (func3 == 3'b010);

    //==================================================
    // Branch instructions
    //==================================================
    wire i_beq, i_bne, i_blt, i_bge, i_bltu, i_bgeu;

    assign i_beq  = btype && (func3 == 3'b000);
    assign i_bne  = btype && (func3 == 3'b001);
    assign i_blt  = btype && (func3 == 3'b100);
    assign i_bge  = btype && (func3 == 3'b101);
    assign i_bltu = btype && (func3 == 3'b110);
    assign i_bgeu = btype && (func3 == 3'b111);

    //==================================================
    // U/J instructions
    //==================================================
    wire i_lui, i_jal, i_jalr;

    assign i_lui  = utype_lui;
    assign i_jal  = jtype_jal;
    assign i_jalr = itype_jalr && (func3 == 3'b000);

    //==================================================
    // Control signals
    //==================================================
    assign wreg =
           i_add  | i_sub  | i_sll  | i_slt  | i_sltu |
           i_xor  | i_srl  | i_sra  | i_or   | i_and  |
           i_addi | i_slli | i_slti | i_sltiu|
           i_xori | i_srli | i_srai | i_ori  | i_andi |
           i_lw   | i_jal  | i_jalr | i_lui;

    assign wmem = i_sw;

    assign jump = i_jal | i_jalr;

    assign branch = i_beq | i_bne | i_blt | i_bge | i_bltu | i_bgeu;

    assign alubsrc =
           i_addi | i_slli | i_slti | i_sltiu |
           i_xori | i_srli | i_srai | i_ori   | i_andi |
           i_lw   | i_sw   | i_jalr;

    //==================================================
    // ALU operation class
    // aluop[0] = R-type
    // aluop[1] = I-type arithmetic
    // aluop[2] = Branch
    // aluop[3] = Load
    // aluop[4] = Store
    //==================================================
    assign aluop[0] = rtype;
    assign aluop[1] = itype;
    assign aluop[2] = btype;
    assign aluop[3] = ltype;
    assign aluop[4] = stype;

    //==================================================
    // Immediate extension select
    // sext[5] = U-type (lui)
    // sext[4] = J-type / jalr
    // sext[3] = B-type
    // sext[2] = S-type
    // sext[1] = shift-immediate
    // sext[0] = normal I-type immediate / load
    //==================================================
    assign sext[5] = i_lui;
    assign sext[4] = i_jal | i_jalr;
    assign sext[3] = i_beq | i_bne | i_blt | i_bge | i_bltu | i_bgeu;
    assign sext[2] = i_sw;
    assign sext[1] = i_slli | i_srli | i_srai;
    assign sext[0] = i_addi | i_slti | i_sltiu | i_xori | i_ori | i_andi | i_lw | i_jalr;

    //==================================================
    // Result source select
    // resrc[3] = lui result
    // resrc[2] = pc + 4 (jal, jalr)
    // resrc[1] = memory data (lw)
    // resrc[0] = ALU result
    //==================================================
    assign resrc[3] = i_lui;
    assign resrc[2] = i_jal | i_jalr;
    assign resrc[1] = i_lw;
    assign resrc[0] =
           i_add  | i_sub  | i_sll  | i_slt  | i_sltu |
           i_xor  | i_srl  | i_sra  | i_or   | i_and  |
           i_addi | i_slli | i_slti | i_sltiu|
           i_xori | i_srli | i_srai | i_ori  | i_andi;

endmodule
