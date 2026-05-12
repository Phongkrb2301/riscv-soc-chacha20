/* module soc_riscv(
    input clk, 
    input clrn 
);

 wire [31:0] pc;
 wire [31:0] instr;
 wire [31:0] ealu;
 wire [31:0] malu;
 wire [31:0] wb_res;

 wire [31:0] cpu_addr;
 wire [31:0] cpu_wdata;
 wire        cpu_write;
 wire        cpu_read;
 wire  [31:0] cpu_rdata;
 wire         cpu_ready;
 // AXI4-Lite Master Interface
 wire [31:0] axi_awaddr;
 wire        axi_awvalid;
 wire        axi_awready;
 wire  [31:0] axi_wdata;
 wire  [3:0]  axi_wstrb;
 wire         axi_wvalid;
 wire        axi_wready;
 wire [1:0]  axi_bresp;
 wire        axi_bvalid;
 wire        axi_bready;
 wire [31:0] axi_araddr;
 wire        axi_arvalid;
 wire        axi_arready;
 wire [31:0] axi_rdata;
 wire [1:0]  axi_rresp;
 wire        axi_rvalid;
 wire        axi_rready;


rv32_cpu rv32_cpu_inst_0(
      .clk(clk),
      .clrn(clrn),
      .pc(pc),
      .instD(instr),
      .ealures(ealu),
      .malures(malu),
      .wb_res(wb_res)
);

cpu_to_axi_bridge cpu_to_axi_bridge_inst_0(
      .clk(clk),
      .reset_n(clrn),
      .cpu_addr(cpu_addr),
      .cpu_wdata(cpu_wdata),
      .cpu_write(cpu_write),
      .cpu_read(cpu_read),
      .cpu_rdata(cpu_rdata),
      .cpu_ready(cpu_ready),
    // AXI4-Lite Master Interface
      .axi_awaddr(axi_awaddr),
      .axi_awvalid(axi_awvalid),
      .axi_awready(axi_awready),
      .axi_wdata(axi_wdata),
      .axi_wstrb(axi_wstrb),
      .axi_wvalid(axi_wvalid),
      .axi_wready(axi_wready),
      .axi_bresp(axi_bresp),
      .axi_bvalid(axi_bvalid),
      .axi_bready(axi_bready),
      .axi_araddr(axi_araddr),
      .axi_arvalid(axi_arvalid),
      .axi_arready(axi_arready),
      .axi_rdata(axi_rdata),
      .axi_rresp(axi_rresp),
      .axi_rvalid(axi_rvalid),
      .axi_rready(axi_rready)
		// nnoois vào để ra đc apb 
);
endmodule 
*/
/* module soc_riscv(
    input clk,
    input clrn
);

    //================ Debug =================
    wire [31:0] pc;
    wire [31:0] instr;
    wire [31:0] ealu;
    wire [31:0] malu;
    wire [31:0] wb_res;

    //================ CPU BUS =================
    wire [31:0] cpu_addr;
    wire [31:0] cpu_wdata;
    wire        cpu_write;
    wire        cpu_read;
    wire [31:0] cpu_rdata;
    wire        cpu_ready;

    //================ AXI =================
    wire [31:0] axi_awaddr;
    wire        axi_awvalid;
    wire        axi_awready;

    wire [31:0] axi_wdata;
    wire [3:0]  axi_wstrb;
    wire        axi_wvalid;
    wire        axi_wready;

    wire [1:0]  axi_bresp;
    wire        axi_bvalid;
    wire        axi_bready;

    wire [31:0] axi_araddr;
    wire        axi_arvalid;
    wire        axi_arready;

    wire [31:0] axi_rdata;
    wire [1:0]  axi_rresp;
    wire        axi_rvalid;
    wire        axi_rready;

    //================ APB =================
    wire [31:0] PADDR;
    wire [31:0] PWDATA;
    wire [31:0] PRDATA;
    wire        PWRITE;
    wire        PSEL;
    wire        PENABLE;
    wire        PREADY;
    wire        PSLVERR;

    //================================================
    // CPU
    //================================================
    rv32_cpu u_cpu (
        .clk(clk),
        .clrn(clrn),

        .pc(pc),
        .instD(instr),
        .ealures(ealu),
        .malures(malu),
        .wb_res(wb_res),

        // BUS
        .cpu_addr(cpu_addr),
        .cpu_wdata(cpu_wdata),
        .cpu_write(cpu_write),
        .cpu_read(cpu_read),
        .cpu_rdata(cpu_rdata),
        .cpu_ready(cpu_ready)
    );

    //================================================
    // CPU → AXI
    //================================================
    cpu_to_axi_bridge u_cpu_axi (
        .clk(clk),
        .reset_n(clrn),

        .cpu_addr(cpu_addr),
        .cpu_wdata(cpu_wdata),
        .cpu_write(cpu_write),
        .cpu_read(cpu_read),
        .cpu_rdata(cpu_rdata),
        .cpu_ready(cpu_ready),

        .axi_awaddr(axi_awaddr),
        .axi_awvalid(axi_awvalid),
        .axi_awready(axi_awready),

        .axi_wdata(axi_wdata),
        .axi_wstrb(axi_wstrb),
        .axi_wvalid(axi_wvalid),
        .axi_wready(axi_wready),

        .axi_bresp(axi_bresp),
        .axi_bvalid(axi_bvalid),
        .axi_bready(axi_bready),

        .axi_araddr(axi_araddr),
        .axi_arvalid(axi_arvalid),
        .axi_arready(axi_arready),

        .axi_rdata(axi_rdata),
        .axi_rresp(axi_rresp),
        .axi_rvalid(axi_rvalid),
        .axi_rready(axi_rready)
    );

    //================================================
    // AXI → APB bridge
    //================================================
    bridge32 u_bridge (
        .clk(clk),
        .res_n(clrn),

        .arvalid(axi_arvalid),
        .araddr(axi_araddr),
        .arready(axi_arready),

        .rdata(axi_rdata),
        .rresp(axi_rresp),
        .rready(axi_rready),
        .rvalid(axi_rvalid),

        .awvalid(axi_awvalid),
        .awaddr(axi_awaddr),
        .awready(axi_awready),

        .wvalid(axi_wvalid),
        .wdata(axi_wdata),
        .wstrb(axi_wstrb),
        .wready(axi_wready),

        .bready(axi_bready),
        .bvalid(axi_bvalid),
        .bresp(axi_bresp),

        .PADDR(PADDR),
        .PWDATA(PWDATA),
        .PRDATA(PRDATA),
        .PWRITE(PWRITE),
        .PSEL(PSEL),
        .PENABLE(PENABLE),
        .PREADY(PREADY),
        .PSLVERR(PSLVERR)
    );


    //================================================
    // APB slave (tạm = RAM)
    //================================================
    apb_slave u_apb (
        .RSTN(clrn),
        .PCLK(clk),
        .PWRITE(PWRITE),
        .PSEL(PSEL),
        .PENABLE(PENABLE),
        .PADDR(PADDR),
        .PWDATA(PWDATA),
        .PREADY(PREADY),
        .PRDATA(PRDATA),
        .PSLVERR(PSLVERR)
    );

endmodule */
/* 
module soc_riscv (
    input  wire clk,
    input  wire clrn
);

    //================================================
    // DEBUG SIGNALS
    //================================================
    wire [31:0] pc;
    wire [31:0] instr;
    wire [31:0] ealu;
    wire [31:0] malu;
    wire [31:0] wb_res;

    //================================================
    // CPU CUSTOM BUS
    //================================================
    wire [31:0] cpu_addr;
    wire [31:0] cpu_wdata;
    wire        cpu_write;
    wire        cpu_read;
    wire [31:0] cpu_rdata;
    wire        cpu_ready;

    //================================================
    // AXI SIGNALS
    //================================================
    wire [31:0] axi_awaddr;
    wire        axi_awvalid;
    wire        axi_awready;

    wire [31:0] axi_wdata;
    wire [3:0]  axi_wstrb;
    wire        axi_wvalid;
    wire        axi_wready;

    wire [1:0]  axi_bresp;
    wire        axi_bvalid;
    wire        axi_bready;

    wire [31:0] axi_araddr;
    wire        axi_arvalid;
    wire        axi_arready;

    wire [31:0] axi_rdata;
    wire [1:0]  axi_rresp;
    wire        axi_rvalid;
    wire        axi_rready;

    //================================================
    // APB SIGNALS
    //================================================
    wire [31:0] PADDR;
    wire [31:0] PWDATA;
    wire [31:0] PRDATA;
    wire        PWRITE;
    wire        PSEL;
    wire        PENABLE;
    wire        PREADY;
    wire        PSLVERR;

    //================================================
    // CPU
    //================================================
    rv32_cpu u_cpu (
        .clk      (clk),
        .clrn     (clrn),

        .pc       (pc),
        .instD    (instr),
        .ealures  (ealu),
        .malures  (malu),
        .wb_res   (wb_res),

        .cpu_addr (cpu_addr),
        .cpu_wdata(cpu_wdata),
        .cpu_write(cpu_write),
        .cpu_read (cpu_read),
        .cpu_rdata(cpu_rdata),
        .cpu_ready(cpu_ready)
    );

    //================================================
    // CPU TO AXI BRIDGE
    //================================================
    cpu_to_axi_bridge u_cpu_axi (
        .clk        (clk),
        .reset_n    (clrn),

        .cpu_addr   (cpu_addr),
        .cpu_wdata  (cpu_wdata),
        .cpu_write  (cpu_write),
        .cpu_read   (cpu_read),
        .cpu_rdata  (cpu_rdata),
        .cpu_ready  (cpu_ready),

        .axi_awaddr (axi_awaddr),
        .axi_awvalid(axi_awvalid),
        .axi_awready(axi_awready),

        .axi_wdata  (axi_wdata),
        .axi_wstrb  (axi_wstrb),
        .axi_wvalid (axi_wvalid),
        .axi_wready (axi_wready),

        .axi_bresp  (axi_bresp),
        .axi_bvalid (axi_bvalid),
        .axi_bready (axi_bready),

        .axi_araddr (axi_araddr),
        .axi_arvalid(axi_arvalid),
        .axi_arready(axi_arready),

        .axi_rdata  (axi_rdata),
        .axi_rresp  (axi_rresp),
        .axi_rvalid (axi_rvalid),
        .axi_rready (axi_rready)
    );

    //================================================
    // AXI TO APB BRIDGE
    //================================================
    bridge32 u_bridge (
        .clk     (clk),
        .res_n   (clrn),

        .arvalid (axi_arvalid),
        .araddr  (axi_araddr),
        .arready (axi_arready),

        .rdata   (axi_rdata),
        .rresp   (axi_rresp),
        .rready  (axi_rready),
        .rvalid  (axi_rvalid),

        .awvalid (axi_awvalid),
        .awaddr  (axi_awaddr),
        .awready (axi_awready),

        .wvalid  (axi_wvalid),
        .wdata   (axi_wdata),
        .wstrb   (axi_wstrb),
        .wready  (axi_wready),

        .bready  (axi_bready),
        .bvalid  (axi_bvalid),
        .bresp   (axi_bresp),

        .PADDR   (PADDR),
        .PWDATA  (PWDATA),
        .PRDATA  (PRDATA),
        .PWRITE  (PWRITE),
        .PSEL    (PSEL),
        .PENABLE (PENABLE),
        .PREADY  (PREADY),
        .PSLVERR (PSLVERR)
    );

    //================================================
    // APB SLAVE
    //================================================
    apb_slave u_apb (
        .RSTN    (clrn),
        .PCLK    (clk),
        .PWRITE  (PWRITE),
        .PSEL    (PSEL),
        .PENABLE (PENABLE),
        .PADDR   (PADDR),
        .PWDATA  (PWDATA),
        .PREADY  (PREADY),
        .PRDATA  (PRDATA),
        .PSLVERR (PSLVERR)
    );

endmodule
*/
module soc_riscv (
    input  wire clk,
    input  wire clrn
);

    //================================================
    // DEBUG SIGNALS
    //================================================
    wire [31:0] pc;
    wire [31:0] instr;
    wire [31:0] ealu;
    wire [31:0] malu;
    wire [31:0] wb_res;

    //================================================
    // CPU CUSTOM BUS
    //================================================
    wire [31:0] cpu_addr;
    wire [31:0] cpu_wdata;
    wire        cpu_write;
    wire        cpu_read;
    wire [31:0] cpu_rdata;
    wire        cpu_ready;

    //================================================
    // AXI SIGNALS
    //================================================
    wire [31:0] axi_awaddr;
    wire        axi_awvalid;
    wire        axi_awready;

    wire [31:0] axi_wdata;
    wire [3:0]  axi_wstrb;
    wire        axi_wvalid;
    wire        axi_wready;

    wire [1:0]  axi_bresp;
    wire        axi_bvalid;
    wire        axi_bready;

    wire [31:0] axi_araddr;
    wire        axi_arvalid;
    wire        axi_arready;

    wire [31:0] axi_rdata;
    wire [1:0]  axi_rresp;
    wire        axi_rvalid;
    wire        axi_rready;

    //================================================
    // APB SIGNALS
    //================================================
    wire [31:0] PADDR;
    wire [31:0] PWDATA;
    wire [31:0] PRDATA;
    wire        PWRITE;
    wire        PSEL;
    wire        PENABLE;
    wire        PREADY;
    wire        PSLVERR;

    //================================================
    // APB SLAVE <-> CHACHA CORE SIGNALS
    //================================================
    wire         chacha_init;
    wire         chacha_next;
    wire [255:0] chacha_key;
    wire         chacha_keylen;
    wire [63:0]  chacha_iv;
    wire [63:0]  chacha_ctr;
    wire [4:0]   chacha_rounds;
    wire [511:0] chacha_data_in;

    wire         chacha_ready;
    wire [511:0] chacha_data_out;
    wire         chacha_data_out_valid;

    //================================================
    // CPU
    //================================================
    rv32_cpu u_cpu (
        .clk       (clk),
        .clrn      (clrn),

        .pc        (pc),
        .instD     (instr),
        .ealures   (ealu),
        .malures   (malu),
        .wb_res    (wb_res),

        .cpu_addr  (cpu_addr),
        .cpu_wdata (cpu_wdata),
        .cpu_write (cpu_write),
        .cpu_read  (cpu_read),
        .cpu_rdata (cpu_rdata),
        .cpu_ready (cpu_ready)
    );

    //================================================
    // CPU TO AXI BRIDGE
    //================================================
    cpu_to_axi_bridge u_cpu_axi (
        .clk         (clk),
        .reset_n     (clrn),

        .cpu_addr    (cpu_addr),
        .cpu_wdata   (cpu_wdata),
        .cpu_write   (cpu_write),
        .cpu_read    (cpu_read),
        .cpu_rdata   (cpu_rdata),
        .cpu_ready   (cpu_ready),

        .axi_awaddr  (axi_awaddr),
        .axi_awvalid (axi_awvalid),
        .axi_awready (axi_awready),

        .axi_wdata   (axi_wdata),
        .axi_wstrb   (axi_wstrb),
        .axi_wvalid  (axi_wvalid),
        .axi_wready  (axi_wready),

        .axi_bresp   (axi_bresp),
        .axi_bvalid  (axi_bvalid),
        .axi_bready  (axi_bready),

        .axi_araddr  (axi_araddr),
        .axi_arvalid (axi_arvalid),
        .axi_arready (axi_arready),

        .axi_rdata   (axi_rdata),
        .axi_rresp   (axi_rresp),
        .axi_rvalid  (axi_rvalid),
        .axi_rready  (axi_rready)
    );

    //================================================
    // AXI TO APB BRIDGE
    //================================================
    bridge32 u_bridge (
        .clk      (clk),
        .res_n    (clrn),

        .arvalid  (axi_arvalid),
        .araddr   (axi_araddr),
        .arready  (axi_arready),

        .rdata    (axi_rdata),
        .rresp    (axi_rresp),
        .rready   (axi_rready),
        .rvalid   (axi_rvalid),

        .awvalid  (axi_awvalid),
        .awaddr   (axi_awaddr),
        .awready  (axi_awready),

        .wvalid   (axi_wvalid),
        .wdata    (axi_wdata),
        .wstrb    (axi_wstrb),
        .wready   (axi_wready),

        .bready   (axi_bready),
        .bvalid   (axi_bvalid),
        .bresp    (axi_bresp),

        .PADDR    (PADDR),
        .PWDATA   (PWDATA),
        .PRDATA   (PRDATA),
        .PWRITE   (PWRITE),
        .PSEL     (PSEL),
        .PENABLE  (PENABLE),
        .PREADY   (PREADY),
        .PSLVERR  (PSLVERR)
    );

    //================================================
    // APB REGISTER WRAPPER
    //================================================
    apb_slave u_apb (
        .RSTN                 (clrn),
        .PCLK                 (clk),
        .PWRITE               (PWRITE),
        .PSEL                 (PSEL),
        .PENABLE              (PENABLE),
        .PADDR                (PADDR),
        .PWDATA               (PWDATA),
        .PREADY               (PREADY),
        .PRDATA               (PRDATA),
        .PSLVERR              (PSLVERR),

        .chacha_init          (chacha_init),
        .chacha_next          (chacha_next),
        .chacha_key           (chacha_key),
        .chacha_keylen        (chacha_keylen),
        .chacha_iv            (chacha_iv),
        .chacha_ctr           (chacha_ctr),
        .chacha_rounds        (chacha_rounds),
        .chacha_data_in       (chacha_data_in),

        .chacha_ready         (chacha_ready),
        .chacha_data_out      (chacha_data_out),
        .chacha_data_out_valid(chacha_data_out_valid)
    );

    //================================================
    // CHACHA20 CORE
    //================================================
    chacha_core u_chacha_core (
        .clk            (clk),
        .reset_n        (clrn),
        .init           (chacha_init),
        .next           (chacha_next),
        .key            (chacha_key),
        .keylen         (chacha_keylen),
        .iv             (chacha_iv),
        .ctr            (chacha_ctr),
        .rounds         (chacha_rounds),
        .data_in        (chacha_data_in),
        .ready          (chacha_ready),
        .data_out       (chacha_data_out),
        .data_out_valid (chacha_data_out_valid)
    );

endmodule