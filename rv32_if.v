/* 
module rv32_if(pcsrc,pc,target_pc,npc,pc4,ins); 
 input [31:0]pc; //programcounter
 input pcsrc; //nextpc(npc)select
 input [31:0] target_pc;
 output[31:0]npc; //nextpc
 output[31:0]pc4; //pc+4
 output[31:0]ins; //instfrominstmem
 mux2x32 next_pc(pc4,target_pc,pcsrc,npc); //npcselect
 cla32 pc_plus4(pc,32'h4,1'b0,pc4); //pc+4
 rv32_ins_mem inst_mem(pc,ins); //instmem
 endmodule
 */
 module rv32_if (
    input  wire        clk,

    //========================================================
    // Luồng fetch lệnh của RISC-V
    //========================================================
    input  wire        epcsrc,
    input  wire [31:0] pc,
    input  wire [31:0] etarget_pc,

    output wire [31:0] npc,
    output wire [31:0] pc4,
    output wire [31:0] instF,

    //========================================================
    // Loader instruction memory từ Nios II
    //========================================================
    input  wire        imem_loader_we,
    input  wire [5:0]  imem_loader_addr,
    input  wire [31:0] imem_loader_wdata,
    output wire [31:0] imem_loader_rdata
);

    //========================================================
    // Chọn PC kế tiếp
    // epcsrc = 0: PC tiếp theo = PC + 4
    // epcsrc = 1: nhảy branch/jump đến etarget_pc
    //========================================================
    mux2x32 next_pc (
        pc4,
        etarget_pc,
        epcsrc,
        npc
    );

    //========================================================
    // Tính PC + 4
    //========================================================
    cla32 pc_plus4 (
        pc,
        32'h0000_0004,
        1'b0,
        pc4
    );

    //========================================================
    // Instruction memory
    // - RISC-V đọc lệnh theo PC
    // - Nios II ghi machine code vào cùng bộ nhớ này
    //========================================================
    rv32_ins_mem inst_mem (
        .clk          (clk),

        // RISC-V fetch instruction
        .addr         (pc),
        .inst         (instF),

        // Nios II loader
        .loader_we    (imem_loader_we),
        .loader_addr  (imem_loader_addr),
        .loader_wdata (imem_loader_wdata),
        .loader_rdata (imem_loader_rdata)
    );

endmodule

// sửa lại chân connect làm sao để điều khiển bằng boot loader 
