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
*/
/* 
module soc_riscv (
    input  wire clk,
    input  wire clrn,

    // Testbench tạo trigger_valid.
    // Sau này Nios II custom trigger IP sẽ tạo trigger_valid này.
    input  wire trigger_valid,
	  output wire privileged_mode_dbg,
    output wire access_denied_dbg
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
    // PRIVILEGE / SECURE MODE SIGNALS
    //================================================
    wire privileged_mode;
    wire exit_privileged;
    wire cpu_access_denied;
	 assign privileged_mode_dbg = privileged_mode;
assign access_denied_dbg   = cpu_access_denied;

    //================================================
    // CPU CUSTOM BUS - ORIGINAL CPU SIDE
    //================================================
    wire [31:0] cpu_addr;
    wire [31:0] cpu_wdata;
    wire        cpu_write;
    wire        cpu_read;
    wire [31:0] cpu_rdata;
    wire        cpu_ready;

    //================================================
    // CPU CUSTOM BUS - GATED BUS SIDE
    //================================================
    wire [31:0] gated_cpu_addr;
    wire [31:0] gated_cpu_wdata;
    wire        gated_cpu_write;
    wire        gated_cpu_read;
    wire [31:0] gated_cpu_rdata;
    wire        gated_cpu_ready;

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

    // Sau khi ChaCha20 có output valid thì thoát privileged mode
    assign exit_privileged =
    PSEL &&
    PENABLE &&
    PREADY &&
    !PWRITE &&
    (PADDR == 32'h4000_00BC);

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
    // PRIVILEGE CONTROLLER
    // trigger_valid = 1 -> privileged_mode = 1
    // exit_privileged = 1 -> privileged_mode = 0
    //================================================
    privilege_controller u_privilege_controller (
        .clk             (clk),
        .rst_n           (clrn),
        .trigger_valid   (trigger_valid),
        .exit_privileged (exit_privileged),
        .privileged_mode (privileged_mode)
    );

    //================================================
    // CPU SECURE GATE
    // Nếu privileged_mode = 0:
    //   CPU không gửi được read/write tới AXI bridge.
    // Nếu privileged_mode = 1:
    //   CPU bus đi qua bình thường.
    //================================================
    cpu_secure_gate u_cpu_secure_gate (
        .privileged_mode (privileged_mode),

        .cpu_addr_in     (cpu_addr),
        .cpu_wdata_in    (cpu_wdata),
        .cpu_write_in    (cpu_write),
        .cpu_read_in     (cpu_read),

        .cpu_addr_out    (gated_cpu_addr),
        .cpu_wdata_out   (gated_cpu_wdata),
        .cpu_write_out   (gated_cpu_write),
        .cpu_read_out    (gated_cpu_read),

        .bus_rdata_in    (gated_cpu_rdata),
        .bus_ready_in    (gated_cpu_ready),

        .cpu_rdata_out   (cpu_rdata),
        .cpu_ready_out   (cpu_ready),

        .access_denied   (cpu_access_denied)
    );

    //================================================
    // CPU TO AXI BRIDGE
    // Nhận bus đã qua cpu_secure_gate
    //================================================
    cpu_to_axi_bridge u_cpu_axi (
        .clk         (clk),
        .reset_n     (clrn),

        .cpu_addr    (gated_cpu_addr),
        .cpu_wdata   (gated_cpu_wdata),
        .cpu_write   (gated_cpu_write),
        .cpu_read    (gated_cpu_read),
        .cpu_rdata   (gated_cpu_rdata),
        .cpu_ready   (gated_cpu_ready),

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
        .RSTN                  (clrn),
        .PCLK                  (clk),
        .PWRITE                (PWRITE),
        .PSEL                  (PSEL),
        .PENABLE               (PENABLE),
        .PADDR                 (PADDR),
        .PWDATA                (PWDATA),
        .PREADY                (PREADY),
        .PRDATA                (PRDATA),
        .PSLVERR               (PSLVERR),

        .chacha_init           (chacha_init),
        .chacha_next           (chacha_next),
        .chacha_key            (chacha_key),
        .chacha_keylen         (chacha_keylen),
        .chacha_iv             (chacha_iv),
        .chacha_ctr            (chacha_ctr),
        .chacha_rounds         (chacha_rounds),
        .chacha_data_in        (chacha_data_in),

        .chacha_ready          (chacha_ready),
        .chacha_data_out       (chacha_data_out),
        .chacha_data_out_valid (chacha_data_out_valid)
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
*/
module soc_riscv (
    input  wire        clk,
    input  wire        clrn,

    //================================================
    // Điều khiển chạy RISC-V từ Nios II
    //
    // riscv_run = 0: giữ CPU RISC-V ở reset để Nios II nạp instruction
    // riscv_run = 1: cho CPU RISC-V bắt đầu chạy
    //================================================
    input  wire        riscv_run,

    //================================================
    // Trigger vào privileged mode
    // Có thể tạo từ KEY hoặc từ Nios II/top-level
    //================================================
    input  wire        trigger_valid,

    //================================================
    // Loader instruction memory từ Nios II
    //
    // imem_loader_addr  : địa chỉ word 0..63
    // imem_loader_wdata : machine code 32-bit
    // imem_loader_we    : xung ghi
    // imem_loader_rdata : dữ liệu đọc lại để kiểm tra
    //================================================
    input  wire        imem_loader_we,
    input  wire [5:0]  imem_loader_addr,
    input  wire [31:0] imem_loader_wdata,
    output wire [31:0] imem_loader_rdata,

    //================================================
    // Debug outputs
    //================================================
    output wire        privileged_mode_dbg,
    output wire        access_denied_dbg
);

    //================================================
    // CPU RESET CONTROL
    //
    // clrn      : reset tổng của hệ thống, active-low
    // riscv_run : được Nios II điều khiển
    //
    // Khi riscv_run = 0, chỉ CPU RISC-V bị giữ reset.
    // Instruction memory vẫn nhận clock để Nios II ghi chương trình.
    //================================================
    wire cpu_clrn;

    assign cpu_clrn = clrn & riscv_run;

    //================================================
    // DEBUG SIGNALS FROM RISC-V CPU
    //================================================
    wire [31:0] pc;
    wire [31:0] instr;
    wire [31:0] ealu;
    wire [31:0] malu;
    wire [31:0] wb_res;

    //================================================
    // PRIVILEGE / SECURE MODE SIGNALS
    //================================================
    wire privileged_mode;
    wire exit_privileged;
    wire cpu_access_denied;

    assign privileged_mode_dbg = privileged_mode;
    assign access_denied_dbg   = cpu_access_denied;

    //================================================
    // CPU CUSTOM BUS - ORIGINAL CPU SIDE
    //================================================
    wire [31:0] cpu_addr;
    wire [31:0] cpu_wdata;
    wire        cpu_write;
    wire        cpu_read;
    wire [31:0] cpu_rdata;
    wire        cpu_ready;

    //================================================
    // CPU CUSTOM BUS - AFTER SECURE GATE
    //================================================
    wire [31:0] gated_cpu_addr;
    wire [31:0] gated_cpu_wdata;
    wire        gated_cpu_write;
    wire        gated_cpu_read;
    wire [31:0] gated_cpu_rdata;
    wire        gated_cpu_ready;

    //================================================
    // AXI SIGNALS
    //================================================

    // AXI write address channel
    wire [31:0] axi_awaddr;
    wire        axi_awvalid;
    wire        axi_awready;

    // AXI write data channel
    wire [31:0] axi_wdata;
    wire [3:0]  axi_wstrb;
    wire        axi_wvalid;
    wire        axi_wready;

    // AXI write response channel
    wire [1:0]  axi_bresp;
    wire        axi_bvalid;
    wire        axi_bready;

    // AXI read address channel
    wire [31:0] axi_araddr;
    wire        axi_arvalid;
    wire        axi_arready;

    // AXI read data channel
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
    // APB SLAVE <-> CHACHA20 CORE SIGNALS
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
    // EXIT PRIVILEGED MODE
    //
    // CPU thoát privileged mode sau khi đọc xong word
    // output cuối của ChaCha20.
    //
    // Địa chỉ hiện giữ theo thiết kế hiện tại:
    // 0x4000_00BC
    //
    // Cần kiểm tra lại với apb_slave.v nếu vùng DATA_OUT
    // cuối cùng của bạn dùng địa chỉ khác.
    //================================================
    assign exit_privileged =
        PSEL    &&
        PENABLE &&
        PREADY  &&
        !PWRITE &&
        (PADDR == 32'h4000_00BC);

    //================================================
    // RISC-V CPU
    //
    // CPU bị giữ reset trong lúc riscv_run = 0.
    // Instruction memory loader vẫn hoạt động độc lập
    // thông qua imem_loader_*.
    //================================================
    rv32_cpu u_cpu (
        .clk               (clk),
        .clrn              (cpu_clrn),

        // Loader từ Nios II xuống instruction memory
        .imem_loader_we    (imem_loader_we),
        .imem_loader_addr  (imem_loader_addr),
        .imem_loader_wdata (imem_loader_wdata),
        .imem_loader_rdata (imem_loader_rdata),

        // Debug CPU
        .pc                (pc),
        .instD             (instr),
        .ealures           (ealu),
        .malures           (malu),
        .wb_res            (wb_res),

        // External data bus
        .cpu_addr          (cpu_addr),
        .cpu_wdata         (cpu_wdata),
        .cpu_write         (cpu_write),
        .cpu_read          (cpu_read),
        .cpu_rdata         (cpu_rdata),
        .cpu_ready         (cpu_ready)
    );

    //================================================
    // PRIVILEGE CONTROLLER
    //
    // trigger_valid   = 1 -> privileged_mode = 1
    // exit_privileged = 1 -> privileged_mode = 0
    //
    // Controller dùng reset tổng clrn, không dùng cpu_clrn.
    //================================================
    privilege_controller u_privilege_controller (
        .clk             (clk),
        .rst_n           (clrn),
        .trigger_valid   (trigger_valid),
        .exit_privileged (exit_privileged),
        .privileged_mode (privileged_mode)
    );

    //================================================
    // CPU SECURE GATE
    //
    // privileged_mode = 0:
    //   Chặn CPU truy cập bus ChaCha20.
    //
    // privileged_mode = 1:
    //   Cho CPU truyền read/write xuống AXI/APB.
    //================================================
    cpu_secure_gate u_cpu_secure_gate (
        .privileged_mode (privileged_mode),

        // Bus từ CPU
        .cpu_addr_in     (cpu_addr),
        .cpu_wdata_in    (cpu_wdata),
        .cpu_write_in    (cpu_write),
        .cpu_read_in     (cpu_read),

        // Bus sau khi qua secure gate
        .cpu_addr_out    (gated_cpu_addr),
        .cpu_wdata_out   (gated_cpu_wdata),
        .cpu_write_out   (gated_cpu_write),
        .cpu_read_out    (gated_cpu_read),

        // Response từ bus AXI/APB
        .bus_rdata_in    (gated_cpu_rdata),
        .bus_ready_in    (gated_cpu_ready),

        // Response trả về CPU
        .cpu_rdata_out   (cpu_rdata),
        .cpu_ready_out   (cpu_ready),

        // Debug access denied
        .access_denied   (cpu_access_denied)
    );

    //================================================
    // CPU CUSTOM BUS TO AXI BRIDGE
    //================================================
    cpu_to_axi_bridge u_cpu_axi (
        .clk         (clk),
        .reset_n     (clrn),

        // CPU custom bus sau secure gate
        .cpu_addr    (gated_cpu_addr),
        .cpu_wdata   (gated_cpu_wdata),
        .cpu_write   (gated_cpu_write),
        .cpu_read    (gated_cpu_read),
        .cpu_rdata   (gated_cpu_rdata),
        .cpu_ready   (gated_cpu_ready),

        // AXI write address channel
        .axi_awaddr  (axi_awaddr),
        .axi_awvalid (axi_awvalid),
        .axi_awready (axi_awready),

        // AXI write data channel
        .axi_wdata   (axi_wdata),
        .axi_wstrb   (axi_wstrb),
        .axi_wvalid  (axi_wvalid),
        .axi_wready  (axi_wready),

        // AXI write response channel
        .axi_bresp   (axi_bresp),
        .axi_bvalid  (axi_bvalid),
        .axi_bready  (axi_bready),

        // AXI read address channel
        .axi_araddr  (axi_araddr),
        .axi_arvalid (axi_arvalid),
        .axi_arready (axi_arready),

        // AXI read data channel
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

        // AXI read address channel
        .arvalid  (axi_arvalid),
        .araddr   (axi_araddr),
        .arready  (axi_arready),

        // AXI read data channel
        .rdata    (axi_rdata),
        .rresp    (axi_rresp),
        .rready   (axi_rready),
        .rvalid   (axi_rvalid),

        // AXI write address channel
        .awvalid  (axi_awvalid),
        .awaddr   (axi_awaddr),
        .awready  (axi_awready),

        // AXI write data channel
        .wvalid   (axi_wvalid),
        .wdata    (axi_wdata),
        .wstrb    (axi_wstrb),
        .wready   (axi_wready),

        // AXI write response channel
        .bready   (axi_bready),
        .bvalid   (axi_bvalid),
        .bresp    (axi_bresp),

        // APB interface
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
    // APB REGISTER WRAPPER FOR CHACHA20
    //================================================
    apb_slave u_apb (
        .RSTN                  (clrn),
        .PCLK                  (clk),

        // APB interface
        .PWRITE                (PWRITE),
        .PSEL                  (PSEL),
        .PENABLE               (PENABLE),
        .PADDR                 (PADDR),
        .PWDATA                (PWDATA),
        .PREADY                (PREADY),
        .PRDATA                (PRDATA),
        .PSLVERR               (PSLVERR),

        // Control/data tới ChaCha20 core
        .chacha_init           (chacha_init),
        .chacha_next           (chacha_next),
        .chacha_key            (chacha_key),
        .chacha_keylen         (chacha_keylen),
        .chacha_iv             (chacha_iv),
        .chacha_ctr            (chacha_ctr),
        .chacha_rounds         (chacha_rounds),
        .chacha_data_in        (chacha_data_in),

        // Response từ ChaCha20 core
        .chacha_ready          (chacha_ready),
        .chacha_data_out       (chacha_data_out),
        .chacha_data_out_valid (chacha_data_out_valid)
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

