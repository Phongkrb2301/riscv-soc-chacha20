 /* module rv32_cpu(clk,clrn,pc,instD,ealures,malures,wb_res); 
 input clk,clrn; 
 output[31:0]pc; 
 output[31:0]instD; 
 output[31:0]ealures; 
 output[31:0]malures; 
 output[31:0]wb_res; 
 
 wire [31:0]pc4; 
 wire [31:0]instF; 
 wire [31:0]npc; 

 // signal for Decode Stage
 wire [31:0]dpc4; 
 wire [31:0]dpc; 
 wire [31:0]da,db; 
 wire [31:0]dimm; 
 wire [3:0]daluc; 
 wire dalubsrc;
 wire dwreg; 
 wire dwmem; 
 wire [4:0]drs1;
 wire [4:0]drs2;
 wire [4:0]drd;
 wire djump;
 wire dbranch;
 wire [3:0]dresrc;

 wire ewreg;
 wire ewmem;
 wire ejump;
 wire ebranch;
 wire[3:0] ealuc; //inEXEstage
 wire ealubsrc;
 wire[31:0] ea,eb; //aandbinEXEstage
 wire[31:0] epc;
 wire[4:0] ers1;
 wire[4:0] ers2;
 wire[4:0] erd;
 wire[31:0] eimm; //immediateinEXEstage
 wire[31:0] epc4;
 wire[3:0] eresrc;
 wire[31:0] etarget_pc;
 wire[31:0] ealures;
 wire[31:0] ememdata;
 wire epcsrc; 


 wire mwreg; 
 wire[3:0]mresrc;
 wire mwmem;
 wire[31:0]malures;
 wire[31:0]mmemdata;
 wire[31:0]mdo; 
 wire[4:0]mrd; 
 wire[31:0] mimm;
 wire [31:0]mpc4; 
 
 wire wwreg;
 wire[3:0] wresrc;
 wire[31:0] walures;
 wire[4:0] wrd;
 wire[31:0] wimm;
 wire[31:0] wpc4;
 wire[31:0] wdo;

 wire[1:0] fwda;
 wire[1:0] fwdb;
 wire lwstall;
 wire stallf,stalld;
 wire flushd,flushe;

//programcounter 
 rv32_pc prog_cnt(npc,stallf,clk,clrn,pc);

 rv32_if if_stage(epcsrc,pc,etarget_pc,npc,pc4,instF);

//IF_ID pipeline register
 rv32_fd_reg fd_reg(pc4,pc,instF,!stalld,flushd,clk,clrn,dpc4,dpc,instD);

 rv32_id id_stage(clk,clrn,dpc,instD,wb_res,wrd,wwreg,dwreg,dresrc,dwmem,djump,dbranch,daluc,dalubsrc,dimm,da,db,drs1,drs2,drd); 

//ID_EXE pipeline register
 rv32_de_reg de_reg(clk,clrn,flushe,dwreg,dwmem,djump,dbranch,daluc,dalubsrc,da,db,dpc,drs1,drs2,drd,dimm,dpc4,dresrc,ewreg,ewmem,ejump,ebranch,ealuc,ealubsrc,ea,eb,epc,ers1,ers2,erd,eimm,epc4,eresrc);

 //pipe exe 
rv32_ie ie_stage(ealuc,ealubsrc,ea,eb,epc,eimm,malures,wb_res,ejump,ebranch,fwda,fwdb,ealures,ememdata,etarget_pc,epcsrc);

//EXE_MEM pipeline register 
rv32_em_reg em_reg(clk,clrn,ewreg,eresrc,ewmem,ealures,ememdata,erd,eimm,epc4,mwreg,mresrc,mwmem,malures,mmemdata,mrd,mimm,mpc4);
rv32_im mem_stage(mwmem,malures,mmemdata,clk,mdo);

 //MEM_WB pipeline register 
 rv32_mw_reg mw_reg(clk,clrn,mwreg,mresrc,malures,mdo,mrd,mimm,mpc4,wwreg,wresrc,walures,wdo,wrd,wimm,wpc4);
 rv32_iwb wb_stage(walures,wdo,wpc4,wimm,wresrc,wb_res);

 rv32_hazard_unit hu(drs1,drs2,ers1,ers2,erd,epcsrc,eresrc[1],mrd,wrd,mwreg,wwreg,fwda,fwdb,lwstall,stallf,stalld,flushd,flushe);
 endmodule
*/
/* 
module rv32_cpu(
    input         clk,
    input         clrn,
    output [31:0] pc,
    output [31:0] instD,
    output [31:0] ealures,
    output [31:0] malures,
    output [31:0] wb_res,

    // external data bus
    output [31:0] cpu_addr,
    output [31:0] cpu_wdata,
    output        cpu_write,
    output        cpu_read,
    input  [31:0] cpu_rdata,
    input         cpu_ready
); 
 
 wire [31:0] pc4; 
 wire [31:0] instF; 
 wire [31:0] npc; 

 // signal for Decode Stage
 wire [31:0] dpc4; 
 wire [31:0] dpc; 
 wire [31:0] da, db; 
 wire [31:0] dimm; 
 wire [3:0]  daluc; 
 wire        dalubsrc;
 wire        dwreg; 
 wire        dwmem; 
 wire [4:0]  drs1;
 wire [4:0]  drs2;
 wire [4:0]  drd;
 wire        djump;
 wire        dbranch;
 wire [3:0]  dresrc;

 wire        ewreg;
 wire        ewmem;
 wire        ejump;
 wire        ebranch;
 wire [3:0]  ealuc;
 wire        ealubsrc;
 wire [31:0] ea, eb;
 wire [31:0] epc;
 wire [4:0]  ers1;
 wire [4:0]  ers2;
 wire [4:0]  erd;
 wire [31:0] eimm;
 wire [31:0] epc4;
 wire [3:0]  eresrc;
 wire [31:0] etarget_pc;
 wire [31:0] ememdata;
 wire        epcsrc; 

 wire        mwreg; 
 wire [3:0]  mresrc;
 wire        mwmem;
 wire [31:0] mmemdata;
 wire [31:0] mdo; 
 wire [4:0]  mrd; 
 wire [31:0] mimm;
 wire [31:0] mpc4; 
 
 wire        wwreg;
 wire [3:0]  wresrc;
 wire [31:0] walures;
 wire [4:0]  wrd;
 wire [31:0] wimm;
 wire [31:0] wpc4;
 wire [31:0] wdo;

 wire [1:0]  fwda;
 wire [1:0]  fwdb;
 wire        lwstall;
 wire        stallf, stalld;
 wire        flushd, flushe;

 //========================================================
 // memory stall
 //========================================================
 wire memstall;
 wire stallf_all;
 wire stalld_all;

 // ====================================================
 // External memory / bus interface
 // ====================================================
 assign cpu_addr  = malures;
 assign cpu_wdata = mmemdata;
 assign cpu_write = mwmem;
 assign cpu_read  = mresrc[1];   // load instruction
 assign mdo       = cpu_rdata;

 // stall toàn pipeline trước MEM khi bus chưa ready
 assign memstall   = (cpu_write || cpu_read) && !cpu_ready;
 assign stallf_all = stallf | memstall;
 assign stalld_all = stalld | memstall;

 //========================================================
 // program counter 
 //========================================================
 rv32_pc prog_cnt(npc, stallf_all, clk, clrn, pc);

 rv32_if if_stage(epcsrc, pc, etarget_pc, npc, pc4, instF);

 //========================================================
 // IF_ID pipeline register
 //========================================================
 rv32_fd_reg fd_reg(
    pc4, pc, instF,
    !stalld_all,
    flushd,
    clk, clrn,
    dpc4, dpc, instD
 );

 rv32_id id_stage(
    clk, clrn, dpc, instD, wb_res, wrd, wwreg,
    dwreg, dresrc, dwmem, djump, dbranch, daluc, dalubsrc,
    dimm, da, db, drs1, drs2, drd
 ); 

 //========================================================
 // ID_EXE pipeline register
 // ĐÃ THÊM ena = !memstall
 //========================================================
 rv32_de_reg de_reg(
    clk, clrn, flushe, !memstall,
    dwreg, dwmem, djump, dbranch, daluc, dalubsrc,
    da, db, dpc, drs1, drs2, drd, dimm, dpc4, dresrc,
    ewreg, ewmem, ejump, ebranch, ealuc, ealubsrc,
    ea, eb, epc, ers1, ers2, erd, eimm, epc4, eresrc
);
 //========================================================
 // EXE stage 
 //========================================================
 rv32_ie ie_stage(
    ealuc, ealubsrc, ea, eb, epc, eimm,
    malures, wb_res, ejump, ebranch, fwda, fwdb,
    ealures, ememdata, etarget_pc, epcsrc
 );

 //========================================================
 // EXE_MEM pipeline register
 // ĐÃ THÊM ena = !memstall
 //========================================================
rv32_em_reg em_reg(
    clk, clrn, !memstall,
    ewreg, eresrc, ewmem, ealures, ememdata, erd, eimm, epc4,
    mwreg, mresrc, mwmem, malures, mmemdata, mrd, mimm, mpc4
);

 //========================================================
 // MEM_WB pipeline register 
 //========================================================
 rv32_mw_reg mw_reg(
    clk, clrn, !memstall,
    mwreg, mresrc, malures, mdo, mrd, mimm, mpc4,
    wwreg, wresrc, walures, wdo, wrd, wimm, wpc4
);

 rv32_iwb wb_stage(walures, wdo, wpc4, wimm, wresrc, wb_res);

 rv32_hazard_unit hu(
    drs1, drs2, ers1, ers2, erd, epcsrc, eresrc[1],
    mrd, wrd, mwreg, wwreg, fwda, fwdb,
    lwstall, stallf, stalld, flushd, flushe
 );

endmodule
*/
module rv32_cpu(
    input         clk,
    input         clrn,
    output [31:0] pc,
    output [31:0] instD,
    output [31:0] ealures,
    output [31:0] malures,
    output [31:0] wb_res,

    // External data bus: RISC-V <-> AXI/APB
    output [31:0] cpu_addr,
    output [31:0] cpu_wdata,
    output        cpu_write,
    output        cpu_read,
    input  [31:0] cpu_rdata,
    input         cpu_ready,

    // Instruction memory loader: Nios II -> RISC-V instruction memory
      input         imem_loader_we,
    input  [5:0]  imem_loader_addr,
    input  [31:0] imem_loader_wdata,
    output [31:0] imem_loader_rdata
); 
 
 wire [31:0] pc4; 
 wire [31:0] instF; 
 wire [31:0] npc; 

 // signal for Decode Stage
 wire [31:0] dpc4; 
 wire [31:0] dpc; 
 wire [31:0] da, db; 
 wire [31:0] dimm; 
 wire [3:0]  daluc; 
 wire        dalubsrc;
 wire        dwreg; 
 wire        dwmem; 
 wire [4:0]  drs1;
 wire [4:0]  drs2;
 wire [4:0]  drd;
 wire        djump;
 wire        dbranch;
 wire [3:0]  dresrc;

 wire        ewreg;
 wire        ewmem;
 wire        ejump;
 wire        ebranch;
 wire [3:0]  ealuc;
 wire        ealubsrc;
 wire [31:0] ea, eb;
 wire [31:0] epc;
 wire [4:0]  ers1;
 wire [4:0]  ers2;
 wire [4:0]  erd;
 wire [31:0] eimm;
 wire [31:0] epc4;
 wire [3:0]  eresrc;
 wire [31:0] etarget_pc;
 wire [31:0] ememdata;
 wire        epcsrc; 

 wire        mwreg; 
 wire [3:0]  mresrc;
 wire        mwmem;
 wire [31:0] mmemdata;
 wire [31:0] mdo; 
 wire [4:0]  mrd; 
 wire [31:0] mimm;
 wire [31:0] mpc4; 
 
 wire        wwreg;
 wire [3:0]  wresrc;
 wire [31:0] walures;
 wire [4:0]  wrd;
 wire [31:0] wimm;
 wire [31:0] wpc4;
 wire [31:0] wdo;

 wire [1:0]  fwda;
 wire [1:0]  fwdb;
 wire        lwstall;
 wire        stallf, stalld;
 wire        flushd, flushe;

 //========================================================
 // Memory stall
 //========================================================
 wire memstall;
 wire stallf_all;
 wire stalld_all;

 // ====================================================
 // External memory / bus interface
 // ====================================================
 assign cpu_addr  = malures;
 assign cpu_wdata = mmemdata;
 assign cpu_write = mwmem;
 assign cpu_read  = mresrc[1];
 assign mdo       = cpu_rdata;

 // Stall pipeline when external bus is not ready
 assign memstall   = (cpu_write || cpu_read) && !cpu_ready;
 assign stallf_all = stallf | memstall;
 assign stalld_all = stalld | memstall;

 //========================================================
 // Program counter 
 //========================================================
 rv32_pc prog_cnt(npc, stallf_all, clk, clrn, pc);

 //========================================================
 // Instruction fetch stage
 // Added Nios II loader interface here
 //========================================================
rv32_if if_stage (
    .clk               (clk),

    .epcsrc            (epcsrc),
    .pc                (pc),
    .etarget_pc        (etarget_pc),

    .npc               (npc),
    .pc4               (pc4),
    .instF             (instF),

    .imem_loader_we    (imem_loader_we),
    .imem_loader_addr  (imem_loader_addr),
    .imem_loader_wdata (imem_loader_wdata),
    .imem_loader_rdata (imem_loader_rdata)
);
 //========================================================
 // IF_ID pipeline register
 //========================================================
 rv32_fd_reg fd_reg(
    pc4, pc, instF,
    !stalld_all,
    flushd,
    clk, clrn,
    dpc4, dpc, instD
 );

 rv32_id id_stage(
    clk, clrn, dpc, instD, wb_res, wrd, wwreg,
    dwreg, dresrc, dwmem, djump, dbranch, daluc, dalubsrc,
    dimm, da, db, drs1, drs2, drd
 ); 

 //========================================================
 // ID_EXE pipeline register
 //========================================================
 rv32_de_reg de_reg(
    clk, clrn, flushe, !memstall,
    dwreg, dwmem, djump, dbranch, daluc, dalubsrc,
    da, db, dpc, drs1, drs2, drd, dimm, dpc4, dresrc,
    ewreg, ewmem, ejump, ebranch, ealuc, ealubsrc,
    ea, eb, epc, ers1, ers2, erd, eimm, epc4, eresrc
 );

 //========================================================
 // EXE stage 
 //========================================================
 rv32_ie ie_stage(
    ealuc, ealubsrc, ea, eb, epc, eimm,
    malures, wb_res, ejump, ebranch, fwda, fwdb,
    ealures, ememdata, etarget_pc, epcsrc
 );

 //========================================================
 // EXE_MEM pipeline register
 //========================================================
 rv32_em_reg em_reg(
    clk, clrn, !memstall,
    ewreg, eresrc, ewmem, ealures, ememdata, erd, eimm, epc4,
    mwreg, mresrc, mwmem, malures, mmemdata, mrd, mimm, mpc4
 );

 //========================================================
 // MEM_WB pipeline register 
 //========================================================
 rv32_mw_reg mw_reg(
    clk, clrn, !memstall,
    mwreg, mresrc, malures, mdo, mrd, mimm, mpc4,
    wwreg, wresrc, walures, wdo, wrd, wimm, wpc4
 );

 rv32_iwb wb_stage(
    walures, wdo, wpc4, wimm, wresrc, wb_res
 );

 rv32_hazard_unit hu(
    drs1, drs2, ers1, ers2, erd, epcsrc, eresrc[1],
    mrd, wrd, mwreg, wwreg, fwda, fwdb,
    lwstall, stallf, stalld, flushd, flushe
 );

endmodule