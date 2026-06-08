/* module rv32_ins_mem(addr,inst);
    input [31:0] addr; // ROM address
    output [31:0] inst;// ROM content = ROM[a]
    wire [31:0] rom [0:63]; // ROM cells: 64 words * 32 bits
    // ROM[word_addr] = instruction
    assign rom[6'h00] = 32'h00500113; // (00) lui x5, 0x0
    assign rom[6'h01] = 32'h00C00193; // (04) addi x1, x5, 80
    assign rom[6'h02] = 32'hFF718393; // (08) jalr x0, 0(x1)
    assign rom[6'h03] = 32'h0023E233; // (0c) sw x4, 0(x0)
    assign rom[6'h04] = 32'h0041F2B3; // (10) lw x2, 0(x0)
    assign rom[6'h05] = 32'h004282B3; // (14) sub x2, x3, x2
    assign rom[6'h06] = 32'h02728863; // (18) addi x1, x0, 3
    assign rom[6'h07] = 32'h0041A233; // (1c) addi x2, x2, -1
    assign rom[6'h08] = 32'h00020463; // (20) xor x3, x2, x5
    assign rom[6'h09] = 32'h00000293; // (24) addi x2, x0, 255
    assign rom[6'h0a] = 32'h0023A233; // (28) or x4, x3, x2
    assign rom[6'h0b] = 32'h005203B3; // (2c) and x4, x4, x3
    assign rom[6'h0c] = 32'h402383B3; // (30) addi x1, x0, 1
    assign rom[6'h0d] = 32'h0471AA23; // (34) jal x0, loop
    assign rom[6'h0e] = 32'h06002103; // (38) addi x2, x2, -2
    assign rom[6'h0f] = 32'h005104B3; // (3c) addi x2, x0, -1
    assign rom[6'h10] = 32'h008001EF; // (40) sll x2, x2, 15
    assign rom[6'h11] = 32'h00100113; // (44) sll x2, x2, 16
    assign rom[6'h12] = 32'h00910133; // (48) sra x2, x2, 16
    assign rom[6'h13] = 32'h0221A023; // (4c) srl x2, x2, 15
    assign rom[6'h14] = 32'h00210063; // (4c) srl x2, x2, 15
    assign rom[6'h15] = 32'h000000b3; // (54) add x1, x0, x0
    assign rom[6'h16] = 32'h00002103; // (58) lw x2, 0(x0)
    assign rom[6'h17] = 32'h00410133; // (5c) add x2, x2, x4
    assign rom[6'h18] = 32'hffd10113; // (60) addi x2, x2, -1
    assign rom[6'h19] = 32'hfe1ff06f; // (64) bne x2, x0, loop
    assign rom[6'h1a] = 32'h00410113; // (68) addi x2, x2, 4
    assign inst = rom[addr[7:2]]; // Use 6-bit word address to read ROM
endmodule */

/* module rv32_ins_mem(addr,inst);
    input [31:0] addr; // ROM address
    output [31:0] inst;// ROM content = ROM[a]
    wire [31:0] rom [0:63]; // ROM cells: 64 words * 32 bits
    // ROM[word_addr] = instruction
assign rom[6'h00] = 32'h00300093; // (00) addi x1, x0, 3
assign rom[6'h01] = 32'h00500113; // (04) addi x2, x0, 5
assign rom[6'h02] = 32'h002081B3; // (08) add  x3, x1, x2
assign rom[6'h03] = 32'h00000013; // (0c) nop
assign rom[6'h04] = 32'h00000013; // (10) nop
    assign inst = rom[addr[7:2]]; // Use 6-bit word address to read ROM
endmodule */
/* module rv32_ins_mem(addr,inst);
    input [31:0] addr; // ROM address
    output [31:0] inst;// ROM content = ROM[a]

    reg [31:0] rom [0:63]; // ROM cells: 64 words * 32 bits

    assign inst = rom[addr[7:2]]; // Use 6-bit word address to read ROM
endmodule */
 /* 
 module rv32_ins_mem(addr,inst);
    input [31:0] addr; // ROM address
    output [31:0] inst;// ROM content = ROM[a]

    reg [31:0] rom [0:63]; // ROM cells: 4KB = 4 * 1024 
    
    assign inst = rom[addr[7:2]]; // Use 6-bit word address to read ROM
endmodule
*/
/*
module rv32_ins_mem (
    input  wire [31:0] addr,
    output wire [31:0] inst
);

    reg [31:0] rom [0:63];

    assign inst = rom[addr[7:2]];

endmodule
*/
module rv32_ins_mem (
    input  wire        clk,

    // RISC-V fetch instruction
    input  wire [31:0] addr,
    output wire [31:0] inst,

    // Loader từ Nios II
    input  wire        loader_we,
    input  wire [5:0]  loader_addr,
    input  wire [31:0] loader_wdata,
    output wire [31:0] loader_rdata
);

    // 64 word x 32 bit = 256 byte
    reg [31:0] imem [0:63];

    // RISC-V fetch lệnh theo PC
    assign inst = imem[addr[7:2]];

    // Nios II đọc lại instruction đã nạp
    assign loader_rdata = imem[loader_addr];

    // Nios II ghi nguyên một instruction 32-bit
    always @(posedge clk) begin
        if (loader_we) begin
            imem[loader_addr] <= loader_wdata;
        end
    end

endmodule