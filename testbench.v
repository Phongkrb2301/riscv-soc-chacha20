/*`timescale 1ns/1ps
module testbench;
  reg clk, clrn;
  wire [31:0] pc;
  wire [31:0] instr;
  wire [31:0] ealu;
  wire [31:0] malu;
  wire [31:0] wb_res;

  // Instantiate your modules and connections here
  soc_riscv soc_riscv_inst_1(
      .clk(clk),
      .clrn(clrn) 
      //.pc(pc),
      //.instD(instr),
      //.ealures(ealu),
      //.malures(malu),
      //.wb_res(wb_res)
  );

  // Initialize and dump signals to a VCD file
  initial begin
    $dumpfile("output.vcd");      // Open the VCD file for writing
    $dumpvars(0, testbench);      // Dump all signals of module testbench
    clk = 1;                      // Initialize clk
    clrn = 0;                     // Activate reset
    #10;                          // Hold reset for 10 time units
    clrn = 1;                     // Deactivate reset
    #1000000;                        // Simulate for 1000 time units
    $finish;                      // End simulation
  end

  // Generate clock signal
  always #10 clk = ~clk;           // Clock with 10 time unit period
endmodule */
/*`timescale 1ns/1ps
module testbench;

  reg clk, clrn;
  reg [8*128:1] prog_file;
  integer i;

  soc_riscv soc_riscv_inst_1(
      .clk(clk),
      .clrn(clrn)
  );

  initial begin
    // Chọn file chương trình từ command line, nếu không có thì dùng mặc định
    if (!$value$plusargs("PROG=%s", prog_file))
      prog_file = "program.hex";

    $display("Loading program from %0s", prog_file);

    // Clear ROM trước: mặc định tất cả là NOP
    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[i] = 32'h00000013;

    // Nạp file hex vào instruction memory
    $readmemh(prog_file, soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom);

    // Dump sóng
    $dumpfile("output.vcd");
    $dumpvars(0, testbench);

    // Khởi tạo tín hiệu
    clk  = 1'b0;
    clrn = 1'b0;

    // Giữ reset một lúc
    #20;
    clrn = 1'b1;

    // Chạy mô phỏng
    #1000;
    $finish;
  end

  // Clock 20ns chu kỳ
  always #10 clk = ~clk;

endmodule */
/*`timescale 1ns/1ps

module testbench;

  reg clk, clrn;
  integer i;

  soc_riscv soc_riscv_inst_1 (
    .clk(clk),
    .clrn(clrn)
  );

  initial begin
    clk  = 1'b0;
    clrn = 1'b0;

    // Clear instruction ROM trước
    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[i] = 32'h00000013;

    // Đọc file program.hex
    $readmemh("program.hex",
              soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom);

    // In kiểm tra vài ô đầu
    $display("ROM[0] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[0]);
    $display("ROM[1] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[1]);
    $display("ROM[2] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[2]);
    $display("ROM[3] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[3]);
    $display("ROM[4] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[4]);

    // Reset
    #20;
    clrn = 1'b1;

    // Chạy thêm một đoạn rồi dừng
    #1000;
    $finish;
  end

  // Clock 20ns period
  always #10 clk = ~clk;

endmodule */
/* module testbench;

  reg clk, clrn;
  integer i;

  soc_riscv soc_riscv_inst_1 (
    .clk(clk),
    .clrn(clrn)
  );

  initial begin
    clk  = 1'b0;
    clrn = 1'b0;

    // Clear instruction ROM trước
    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[i] = 32'h00000013;

    // Đọc file program.hex
    $readmemh("program.hex",
              soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom);

    // In kiểm tra vài ô đầu
    $display("ROM[0] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[0]);
    $display("ROM[1] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[1]);
    $display("ROM[2] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[2]);
    $display("ROM[3] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[3]);
    $display("ROM[4] = %h", soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[4]);

    // Reset
    #20;
    clrn = 1'b1;

    // Chạy thêm một đoạn rồi dừng
    #1000;
    $finish;
  end

  // Clock 20ns period
  always #10 clk = ~clk;

endmodule */

/* 
module testbench;

  reg clk, clrn;
  integer i;
  integer cycle_count;
  integer start_cycle;

  reg [415:0] cfg_all;

  soc_riscv soc_riscv_inst_1 (
    .clk(clk),
    .clrn(clrn)
  );

  always #10 clk = ~clk;

  initial begin
    clk         = 0;
    clrn        = 0;
    cycle_count = 0;
    start_cycle = -1;
    cfg_all     = 416'd0;

    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom[i] = 32'h00000013;

    $readmemh("program.hex",
      soc_riscv_inst_1.rv32_cpu_inst_0.if_stage.inst_mem.rom);

    @(posedge clk);
    @(posedge clk);
    clrn = 1'b1;

    #5000;
    $display("TIMEOUT");
    $finish;
  end

  always @(posedge clk) begin
    if (!clrn)
      cycle_count <= 0;
    else
      cycle_count <= cycle_count + 1;
  end

  always @(posedge clk) begin
    if (clrn && start_cycle == -1 && soc_riscv_inst_1.pc == 32'h00000000)
      start_cycle <= cycle_count;
  end

  always @(posedge clk) begin
    if (clrn) begin
      $display("[cycle=%0d] PC=%h INSTR=%h mwmem=%b addr=%h data=%h",
        cycle_count,
        soc_riscv_inst_1.pc,
        soc_riscv_inst_1.instr,
        soc_riscv_inst_1.rv32_cpu_inst_0.mwmem,
        soc_riscv_inst_1.rv32_cpu_inst_0.malures,
        soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata
      );
    end
  end

  always @(posedge clk) begin
    if (clrn && soc_riscv_inst_1.rv32_cpu_inst_0.mwmem) begin
      case (soc_riscv_inst_1.rv32_cpu_inst_0.malures)
        32'h4000_0010: cfg_all[ 31:  0] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0014: cfg_all[ 63: 32] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0018: cfg_all[ 95: 64] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_001C: cfg_all[127: 96] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0020: cfg_all[159:128] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0024: cfg_all[191:160] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0028: cfg_all[223:192] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_002C: cfg_all[255:224] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0030: cfg_all[287:256] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0034: cfg_all[319:288] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_0038: cfg_all[351:320] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
        32'h4000_003C: cfg_all[383:352] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;

        32'h4000_0000: begin
          cfg_all[415:384] <= soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata;
          $display("DONE at cycle %0d", cycle_count);
          $display("Total cycles = %0d", cycle_count - start_cycle + 1);
          $display("Final control = %h", soc_riscv_inst_1.rv32_cpu_inst_0.mmemdata);
          $finish;
        end
      endcase
    end
  end

endmodule
*/
/* module testbench;

  reg clk, clrn;
  integer i;
  integer cycle_count;
  integer start_cycle;

  reg [415:0] cfg_all;

  soc_riscv soc_riscv_inst_1 (
    .clk(clk),
    .clrn(clrn)
  );

  // clock 20ns
  always #10 clk = ~clk;

  initial begin
    clk         = 0;
    clrn        = 0;
    cycle_count = 0;
    start_cycle = -1;
    cfg_all     = 416'd0;

    // clear ROM trước
    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.u_cpu.if_stage.inst_mem.rom[i] = 32'h00000013;

    // nạp chương trình
    $readmemh("program.hex",
      soc_riscv_inst_1.u_cpu.if_stage.inst_mem.rom);

    // nhả reset sau 2 chu kỳ
    @(posedge clk);
    @(posedge clk);
    clrn = 1'b1;

    // timeout
    #10000;
    $display("TIMEOUT");
    $finish;
  end

  // đếm chu kỳ
  always @(posedge clk) begin
    if (!clrn)
      cycle_count <= 0;
    else
      cycle_count <= cycle_count + 1;
  end

  // đánh dấu chu kỳ bắt đầu
  always @(posedge clk) begin
    if (clrn && start_cycle == -1)
      start_cycle <= cycle_count;
  end

  // log CPU side
  always @(posedge clk) begin
    if (clrn) begin
      $display("[CPU ][cycle=%0d] PC=%h INSTR=%h cpu_write=%b cpu_read=%b cpu_addr=%h cpu_wdata=%h cpu_rdata=%h",
        cycle_count,
        soc_riscv_inst_1.pc,
        soc_riscv_inst_1.instr,
        soc_riscv_inst_1.cpu_write,
        soc_riscv_inst_1.cpu_read,
        soc_riscv_inst_1.cpu_addr,
        soc_riscv_inst_1.cpu_wdata,
        soc_riscv_inst_1.cpu_rdata
      );
    end
  end

  // log AXI side
  always @(posedge clk) begin
    if (clrn) begin
      if (soc_riscv_inst_1.axi_awvalid || soc_riscv_inst_1.axi_wvalid ||
          soc_riscv_inst_1.axi_bvalid  || soc_riscv_inst_1.axi_arvalid ||
          soc_riscv_inst_1.axi_rvalid) begin

        $display("[AXI ][cycle=%0d] AWV=%b AWR=%b AWADDR=%h | WV=%b WR=%b WDATA=%h | BV=%b BR=%b BRESP=%b | ARV=%b ARR=%b ARADDR=%h | RV=%b RR=%b RDATA=%h RRESP=%b",
          cycle_count,
          soc_riscv_inst_1.axi_awvalid,
          soc_riscv_inst_1.axi_awready,
          soc_riscv_inst_1.axi_awaddr,
          soc_riscv_inst_1.axi_wvalid,
          soc_riscv_inst_1.axi_wready,
          soc_riscv_inst_1.axi_wdata,
          soc_riscv_inst_1.axi_bvalid,
          soc_riscv_inst_1.axi_bready,
          soc_riscv_inst_1.axi_bresp,
          soc_riscv_inst_1.axi_arvalid,
          soc_riscv_inst_1.axi_arready,
          soc_riscv_inst_1.axi_araddr,
          soc_riscv_inst_1.axi_rvalid,
          soc_riscv_inst_1.axi_rready,
          soc_riscv_inst_1.axi_rdata,
          soc_riscv_inst_1.axi_rresp
        );
      end
    end
  end

  // log APB side
  always @(posedge clk) begin
    if (clrn) begin
      if (soc_riscv_inst_1.PSEL || soc_riscv_inst_1.PENABLE) begin
        $display("[APB ][cycle=%0d] PSEL=%b PENABLE=%b PWRITE=%b PADDR=%h PWDATA=%h PRDATA=%h PREADY=%b PSLVERR=%b",
          cycle_count,
          soc_riscv_inst_1.PSEL,
          soc_riscv_inst_1.PENABLE,
          soc_riscv_inst_1.PWRITE,
          soc_riscv_inst_1.PADDR,
          soc_riscv_inst_1.PWDATA,
          soc_riscv_inst_1.PRDATA,
          soc_riscv_inst_1.PREADY,
          soc_riscv_inst_1.PSLVERR
        );
      end
    end
  end

  // bắt write hoàn tất tại APB slave
  always @(posedge clk) begin
    if (clrn &&
        soc_riscv_inst_1.PSEL &&
        soc_riscv_inst_1.PENABLE &&
        soc_riscv_inst_1.PREADY &&
        soc_riscv_inst_1.PWRITE) begin

      case (soc_riscv_inst_1.PADDR)
        32'h4000_0010: cfg_all[ 31:  0] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0014: cfg_all[ 63: 32] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0018: cfg_all[ 95: 64] <= soc_riscv_inst_1.PWDATA;
        32'h4000_001C: cfg_all[127: 96] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0020: cfg_all[159:128] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0024: cfg_all[191:160] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0028: cfg_all[223:192] <= soc_riscv_inst_1.PWDATA;
        32'h4000_002C: cfg_all[255:224] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0030: cfg_all[287:256] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0034: cfg_all[319:288] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0038: cfg_all[351:320] <= soc_riscv_inst_1.PWDATA;
        32'h4000_003C: cfg_all[383:352] <= soc_riscv_inst_1.PWDATA;

        32'h4000_0000: begin
          cfg_all[415:384] <= soc_riscv_inst_1.PWDATA;
          $display("DONE at cycle %0d", cycle_count);
          $display("Total cycles = %0d", cycle_count - start_cycle + 1);
          $display("Final control = %h", soc_riscv_inst_1.PWDATA);
          $display("CFG_ALL      = %h", cfg_all);
          $finish;
        end
      endcase
    end
  end

endmodule */
/* 
module testbench;

  reg clk, clrn;
  integer i;
  integer cycle_count;
  integer start_cycle;

  reg [415:0] cfg_all;

  soc_riscv soc_riscv_inst_1 (
    .clk(clk),
    .clrn(clrn)
  );

  always #10 clk = ~clk;

  initial begin
    clk         = 0;
    clrn        = 0;
    cycle_count = 0;
    start_cycle = -1;
    cfg_all     = 416'd0;

    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.u_cpu.if_stage.inst_mem.rom[i] = 32'h00000013;

    $readmemh("program.hex", soc_riscv_inst_1.u_cpu.if_stage.inst_mem.rom);

    @(posedge clk);
    @(posedge clk);
    clrn = 1'b1;

    #10000;
    $display("TIMEOUT");
    $finish;
  end

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, testbench);
  end

  always @(posedge clk) begin
    if (!clrn)
      cycle_count <= 0;
    else
      cycle_count <= cycle_count + 1;
  end

  always @(posedge clk) begin
    if (clrn && start_cycle == -1)
      start_cycle <= cycle_count;
  end

  always @(posedge clk) begin
    if (clrn) begin
      $display("[CPU ][cycle=%0d] PC=%h INSTR=%h cpu_write=%b cpu_read=%b cpu_addr=%h cpu_wdata=%h cpu_rdata=%h cpu_ready=%b",
        cycle_count,
        soc_riscv_inst_1.pc,
        soc_riscv_inst_1.instr,
        soc_riscv_inst_1.cpu_write,
        soc_riscv_inst_1.cpu_read,
        soc_riscv_inst_1.cpu_addr,
        soc_riscv_inst_1.cpu_wdata,
        soc_riscv_inst_1.cpu_rdata,
        soc_riscv_inst_1.cpu_ready
      );
    end
  end

  always @(posedge clk) begin
    if (clrn) begin
      if (soc_riscv_inst_1.axi_awvalid || soc_riscv_inst_1.axi_wvalid ||
          soc_riscv_inst_1.axi_bvalid  || soc_riscv_inst_1.axi_arvalid ||
          soc_riscv_inst_1.axi_rvalid) begin

        $display("[AXI ][cycle=%0d] AWV=%b AWR=%b AWADDR=%h | WV=%b WR=%b WDATA=%h | BV=%b BR=%b BRESP=%b | ARV=%b ARR=%b ARADDR=%h | RV=%b RR=%b RDATA=%h RRESP=%b",
          cycle_count,
          soc_riscv_inst_1.axi_awvalid,
          soc_riscv_inst_1.axi_awready,
          soc_riscv_inst_1.axi_awaddr,
          soc_riscv_inst_1.axi_wvalid,
          soc_riscv_inst_1.axi_wready,
          soc_riscv_inst_1.axi_wdata,
          soc_riscv_inst_1.axi_bvalid,
          soc_riscv_inst_1.axi_bready,
          soc_riscv_inst_1.axi_bresp,
          soc_riscv_inst_1.axi_arvalid,
          soc_riscv_inst_1.axi_arready,
          soc_riscv_inst_1.axi_araddr,
          soc_riscv_inst_1.axi_rvalid,
          soc_riscv_inst_1.axi_rready,
          soc_riscv_inst_1.axi_rdata,
          soc_riscv_inst_1.axi_rresp
        );
      end
    end
  end

  always @(posedge clk) begin
    if (clrn) begin
      if (soc_riscv_inst_1.PSEL || soc_riscv_inst_1.PENABLE) begin
        $display("[APB ][cycle=%0d] PSEL=%b PENABLE=%b PWRITE=%b PADDR=%h PWDATA=%h PRDATA=%h PREADY=%b PSLVERR=%b",
          cycle_count,
          soc_riscv_inst_1.PSEL,
          soc_riscv_inst_1.PENABLE,
          soc_riscv_inst_1.PWRITE,
          soc_riscv_inst_1.PADDR,
          soc_riscv_inst_1.PWDATA,
          soc_riscv_inst_1.PRDATA,
          soc_riscv_inst_1.PREADY,
          soc_riscv_inst_1.PSLVERR
        );
      end
    end
  end

  always @(posedge clk) begin
    if (clrn &&
        soc_riscv_inst_1.PSEL &&
        soc_riscv_inst_1.PENABLE &&
        soc_riscv_inst_1.PREADY &&
        soc_riscv_inst_1.PWRITE) begin

      case (soc_riscv_inst_1.PADDR)
        32'h4000_0010: cfg_all[ 31:  0] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0014: cfg_all[ 63: 32] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0018: cfg_all[ 95: 64] <= soc_riscv_inst_1.PWDATA;
        32'h4000_001C: cfg_all[127: 96] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0020: cfg_all[159:128] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0024: cfg_all[191:160] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0028: cfg_all[223:192] <= soc_riscv_inst_1.PWDATA;
        32'h4000_002C: cfg_all[255:224] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0030: cfg_all[287:256] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0034: cfg_all[319:288] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0038: cfg_all[351:320] <= soc_riscv_inst_1.PWDATA;
        32'h4000_003C: cfg_all[383:352] <= soc_riscv_inst_1.PWDATA;

        32'h4000_0000: begin
          cfg_all[415:384] <= soc_riscv_inst_1.PWDATA;
          $display("DONE at cycle %0d", cycle_count);
          $display("Total cycles = %0d", cycle_count - start_cycle + 1);
          $display("Final control = %h", soc_riscv_inst_1.PWDATA);
          $display("CFG_ALL      = %h", cfg_all);
          $finish;
        end
      endcase
    end
  end

endmodule
*/
/* module testbench;

  reg clk, clrn;
  integer i;
  integer cycle_count;
  integer start_cycle;

  reg [415:0] cfg_all;

  // checker cho register 0x4000_001C
  reg [31:0] default_1c;
  reg [31:0] read_data_1c;
  integer    check_state;

  localparam TARGET_ADDR = 32'h4000_001C;

  soc_riscv soc_riscv_inst_1 (
    .clk(clk),
    .clrn(clrn)
  );

  always #10 clk = ~clk;

  initial begin
    clk         = 0;
    clrn        = 0;
    cycle_count = 0;
    start_cycle = -1;
    cfg_all     = 416'd0;

    default_1c  = 32'd0;
    read_data_1c = 32'd0;
    check_state = 0;

    for (i = 0; i < 64; i = i + 1)
      soc_riscv_inst_1.u_cpu.if_stage.inst_mem.rom[i] = 32'h00000013;

    $readmemh("program.hex", soc_riscv_inst_1.u_cpu.if_stage.inst_mem.rom);

    @(posedge clk);
    @(posedge clk);
    clrn = 1'b1;

    #10000;
    $display("TIMEOUT");
    $finish;
  end

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, testbench);
  end

  always @(posedge clk) begin
    if (!clrn)
      cycle_count <= 0;
    else
      cycle_count <= cycle_count + 1;
  end

  always @(posedge clk) begin
    if (clrn && start_cycle == -1)
      start_cycle <= cycle_count;
  end

  //========================
  // Monitor CPU
  //========================
  always @(posedge clk) begin
    if (clrn) begin
      $display("[CPU ][cycle=%0d] PC=%h INSTR=%h cpu_write=%b cpu_read=%b cpu_addr=%h cpu_wdata=%h cpu_rdata=%h cpu_ready=%b",
        cycle_count,
        soc_riscv_inst_1.pc,
        soc_riscv_inst_1.instr,
        soc_riscv_inst_1.cpu_write,
        soc_riscv_inst_1.cpu_read,
        soc_riscv_inst_1.cpu_addr,
        soc_riscv_inst_1.cpu_wdata,
        soc_riscv_inst_1.cpu_rdata,
        soc_riscv_inst_1.cpu_ready
      );
    end
  end

  //========================
  // Monitor AXI
  //========================
  always @(posedge clk) begin
    if (clrn) begin
      if (soc_riscv_inst_1.axi_awvalid || soc_riscv_inst_1.axi_wvalid ||
          soc_riscv_inst_1.axi_bvalid  || soc_riscv_inst_1.axi_arvalid ||
          soc_riscv_inst_1.axi_rvalid) begin

        $display("[AXI ][cycle=%0d] AWV=%b AWR=%b AWADDR=%h | WV=%b WR=%b WDATA=%h | BV=%b BR=%b BRESP=%b | ARV=%b ARR=%b ARADDR=%h | RV=%b RR=%b RDATA=%h RRESP=%b",
          cycle_count,
          soc_riscv_inst_1.axi_awvalid,
          soc_riscv_inst_1.axi_awready,
          soc_riscv_inst_1.axi_awaddr,
          soc_riscv_inst_1.axi_wvalid,
          soc_riscv_inst_1.axi_wready,
          soc_riscv_inst_1.axi_wdata,
          soc_riscv_inst_1.axi_bvalid,
          soc_riscv_inst_1.axi_bready,
          soc_riscv_inst_1.axi_bresp,
          soc_riscv_inst_1.axi_arvalid,
          soc_riscv_inst_1.axi_arready,
          soc_riscv_inst_1.axi_araddr,
          soc_riscv_inst_1.axi_rvalid,
          soc_riscv_inst_1.axi_rready,
          soc_riscv_inst_1.axi_rdata,
          soc_riscv_inst_1.axi_rresp
        );
      end
    end
  end

  //========================
  // Monitor APB
  //========================
  always @(posedge clk) begin
    if (clrn) begin
      if (soc_riscv_inst_1.PSEL || soc_riscv_inst_1.PENABLE) begin
        $display("[APB ][cycle=%0d] PSEL=%b PENABLE=%b PWRITE=%b PADDR=%h PWDATA=%h PRDATA=%h PREADY=%b PSLVERR=%b",
          cycle_count,
          soc_riscv_inst_1.PSEL,
          soc_riscv_inst_1.PENABLE,
          soc_riscv_inst_1.PWRITE,
          soc_riscv_inst_1.PADDR,
          soc_riscv_inst_1.PWDATA,
          soc_riscv_inst_1.PRDATA,
          soc_riscv_inst_1.PREADY,
          soc_riscv_inst_1.PSLVERR
        );
      end
    end
  end

  //========================
  // Capture cfg_all on write
  //========================
  always @(posedge clk) begin
    if (clrn &&
        soc_riscv_inst_1.PSEL &&
        soc_riscv_inst_1.PENABLE &&
        soc_riscv_inst_1.PREADY &&
        soc_riscv_inst_1.PWRITE) begin

      case (soc_riscv_inst_1.PADDR)
        32'h4000_0010: cfg_all[ 31:  0] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0014: cfg_all[ 63: 32] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0018: cfg_all[ 95: 64] <= soc_riscv_inst_1.PWDATA;
        32'h4000_001C: cfg_all[127: 96] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0020: cfg_all[159:128] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0024: cfg_all[191:160] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0028: cfg_all[223:192] <= soc_riscv_inst_1.PWDATA;
        32'h4000_002C: cfg_all[255:224] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0030: cfg_all[287:256] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0034: cfg_all[319:288] <= soc_riscv_inst_1.PWDATA;
        32'h4000_0038: cfg_all[351:320] <= soc_riscv_inst_1.PWDATA;
        32'h4000_003C: cfg_all[383:352] <= soc_riscv_inst_1.PWDATA;

        32'h4000_0000: begin
          cfg_all[415:384] <= soc_riscv_inst_1.PWDATA;
          $display("DONE at cycle %0d", cycle_count);
          $display("Total cycles = %0d", cycle_count - start_cycle + 1);
          $display("Final control = %h", soc_riscv_inst_1.PWDATA);
          $display("CFG_ALL      = %h", cfg_all);
          $finish;
        end
      endcase
    end
  end

  //========================
  // CHECK SEQUENCE for 0x4000_001C
  //========================
  always @(posedge clk) begin
    if (clrn &&
        soc_riscv_inst_1.PSEL &&
        soc_riscv_inst_1.PENABLE &&
        soc_riscv_inst_1.PREADY &&
        soc_riscv_inst_1.PADDR == TARGET_ADDR) begin

      // READ transaction
      if (!soc_riscv_inst_1.PWRITE) begin
        read_data_1c <= soc_riscv_inst_1.PRDATA;

        case (check_state)
          0: begin
            default_1c <= soc_riscv_inst_1.PRDATA;
            $display("[CHECK] STEP0: READ default @%h = %h",
                     TARGET_ADDR, soc_riscv_inst_1.PRDATA);
            check_state <= 1;
          end

          2: begin
            if (soc_riscv_inst_1.PRDATA !== 32'h000000FF) begin
              $display("[ERROR] STEP2 fail: expect FF, got %h", soc_riscv_inst_1.PRDATA);
              $finish;
            end
            $display("[CHECK] STEP2 PASS: READ back FF");
            check_state <= 3;
          end

          4: begin
            if (soc_riscv_inst_1.PRDATA !== 32'h00000055) begin
              $display("[ERROR] STEP4 fail: expect 55, got %h", soc_riscv_inst_1.PRDATA);
              $finish;
            end
            $display("[CHECK] STEP4 PASS: READ back 55");
            check_state <= 5;
          end

          6: begin
            if (soc_riscv_inst_1.PRDATA !== 32'h00000096) begin
              $display("[ERROR] STEP6 fail: expect 96, got %h", soc_riscv_inst_1.PRDATA);
              $finish;
            end
            $display("[CHECK] STEP6 PASS: READ back 96");
            check_state <= 7;
          end

          8: begin
            if (soc_riscv_inst_1.PRDATA !== 32'h00000069) begin
              $display("[ERROR] STEP8 fail: expect 69, got %h", soc_riscv_inst_1.PRDATA);
              $finish;
            end
            $display("[CHECK] STEP8 PASS: READ back 69");
            check_state <= 9;
          end

          10: begin
            if (soc_riscv_inst_1.PRDATA !== default_1c) begin
              $display("[ERROR] STEP10 fail: expect restore default=%h, got %h",
                       default_1c, soc_riscv_inst_1.PRDATA);
              $finish;
            end
            $display("[CHECK] STEP10 PASS: RESTORE default OK = %h", soc_riscv_inst_1.PRDATA);
            $display("[CHECK] FULL SEQUENCE PASS for addr %h", TARGET_ADDR);
            check_state <= 11;
          end

          default: begin
            $display("[WARN ] Unexpected READ at state %0d, data=%h", check_state, soc_riscv_inst_1.PRDATA);
          end
        endcase
      end

      // WRITE transaction
      else begin
        case (check_state)
          1: begin
            if (soc_riscv_inst_1.PWDATA !== 32'h000000FF) begin
              $display("[ERROR] STEP1 fail: expect write FF, got %h", soc_riscv_inst_1.PWDATA);
              $finish;
            end
            $display("[CHECK] STEP1 PASS: WRITE FF");
            check_state <= 2;
          end

          3: begin
            if (soc_riscv_inst_1.PWDATA !== 32'h00000055) begin
              $display("[ERROR] STEP3 fail: expect write 55, got %h", soc_riscv_inst_1.PWDATA);
              $finish;
            end
            $display("[CHECK] STEP3 PASS: WRITE 55");
            check_state <= 4;
          end

          5: begin
            if (soc_riscv_inst_1.PWDATA !== 32'h00000096) begin
              $display("[ERROR] STEP5 fail: expect write 96, got %h", soc_riscv_inst_1.PWDATA);
              $finish;
            end
            $display("[CHECK] STEP5 PASS: WRITE 96");
            check_state <= 6;
          end

          7: begin
            if (soc_riscv_inst_1.PWDATA !== 32'h00000069) begin
              $display("[ERROR] STEP7 fail: expect write 69, got %h", soc_riscv_inst_1.PWDATA);
              $finish;
            end
            $display("[CHECK] STEP7 PASS: WRITE 69");
            check_state <= 8;
          end

          9: begin
            if (soc_riscv_inst_1.PWDATA !== default_1c) begin
              $display("[ERROR] STEP9 fail: expect restore default=%h, got %h",
                       default_1c, soc_riscv_inst_1.PWDATA);
              $finish;
            end
            $display("[CHECK] STEP9 PASS: WRITE BACK default = %h", soc_riscv_inst_1.PWDATA);
            check_state <= 10;
          end

          default: begin
            $display("[WARN ] Unexpected WRITE at state %0d, data=%h", check_state, soc_riscv_inst_1.PWDATA);
          end
        endcase
      end
    end
  end

endmodule
*/
/* 
`timescale 1ns/1ps

module tb_apb_slave_chacha;

    reg         RSTN;
    reg         PCLK;
    reg         PWRITE;
    reg         PSEL;
    reg         PENABLE;
    reg  [31:0] PADDR;
    reg  [31:0] PWDATA;
    wire        PREADY;
    wire [31:0] PRDATA;
    wire        PSLVERR;

    //========================================
    // CHACHA MOCK
    //========================================
    wire         chacha_init;
    wire         chacha_next;
    wire [511:0] chacha_data_in;

    reg          chacha_ready;
    reg  [511:0] chacha_data_out;
    reg          chacha_data_out_valid;

    integer i;
    reg [31:0] rdata;

    //==================================================
    // DUT
    //==================================================
    apb_slave dut (
        .RSTN(RSTN),
        .PCLK(PCLK),
        .PWRITE(PWRITE),
        .PSEL(PSEL),
        .PENABLE(PENABLE),
        .PADDR(PADDR),
        .PWDATA(PWDATA),
        .PREADY(PREADY),
        .PRDATA(PRDATA),
        .PSLVERR(PSLVERR),

        .chacha_init(chacha_init),
        .chacha_next(chacha_next),
        .chacha_key(),
        .chacha_keylen(),
        .chacha_iv(),
        .chacha_ctr(),
        .chacha_rounds(),
        .chacha_data_in(chacha_data_in),

        .chacha_ready(chacha_ready),
        .chacha_data_out(chacha_data_out),
        .chacha_data_out_valid(chacha_data_out_valid)
    );

    //==================================================
    // CLOCK
    //==================================================
    always #5 PCLK = ~PCLK;

    //==================================================
    // APB WRITE
    //==================================================
    task apb_write(input [31:0] addr, input [31:0] data);
    begin
        @(posedge PCLK);
        PSEL=1; PWRITE=1; PENABLE=0;
        PADDR=addr; PWDATA=data;

        @(posedge PCLK);
        PENABLE=1;

        @(posedge PCLK);
        PSEL=0; PWRITE=0; PENABLE=0;
    end
    endtask

    //==================================================
    // APB READ
    //==================================================
    task apb_read(input [31:0] addr);
    begin
        @(posedge PCLK);
        PSEL=1; PWRITE=0; PENABLE=0;
        PADDR=addr;

        @(posedge PCLK);
        PENABLE=1;

        @(posedge PCLK);
        rdata = PRDATA;
        PSEL=0; PENABLE=0;

        $display("READ [%h] = %h", addr, rdata);
    end
    endtask

    //==================================================
    // TEST
    //==================================================
    initial begin
        PCLK=0;
        RSTN=0;
        PSEL=0; PENABLE=0; PWRITE=0;
        PADDR=0; PWDATA=0;

        chacha_ready = 1;
        chacha_data_out_valid = 0;
        chacha_data_out = 0;

        $dumpfile("wave.vcd");
        $dumpvars(0, tb_apb_slave_chacha);

        //----------------------------------
        // RESET
        //----------------------------------
        repeat(3) @(posedge PCLK);
        RSTN=1;
        $display("RESET DONE");

        //----------------------------------
        // CHECK STATUS
        //----------------------------------
        apb_read(32'h4000_0040);

        //----------------------------------
        // WRITE 16 WORD (QUAN TRỌNG NHẤT)
        //----------------------------------
        for(i=0;i<16;i=i+1) begin
            apb_write(32'h4000_0000 + i*4, i);
        end

        //----------------------------------
        // CHECK START
        //----------------------------------
        @(posedge PCLK);
        $display("INIT=%b NEXT=%b BUSY=%b",
                 chacha_init, chacha_next, dut.busy);

        //----------------------------------
        // GIẢ LẬP CORE XONG
        //----------------------------------
        chacha_data_out = 512'hDEADBEEF;
        repeat(3) @(posedge PCLK);

        chacha_data_out_valid = 1;
        @(posedge PCLK);
        chacha_data_out_valid = 0;

        //----------------------------------
        // CHECK OUTPUT
        //----------------------------------
        apb_read(32'h4000_0040); // status
        apb_read(32'h4000_00BC); // data out

        //----------------------------------
        // BLOCK 2
        //----------------------------------
        for(i=0;i<16;i=i+1) begin
            apb_write(32'h4000_0000 + i*4, i+100);
        end

        @(posedge PCLK);
        $display("BLOCK2 INIT=%b NEXT=%b",
                 chacha_init, chacha_next);

        $finish;
    end

endmodule
*/
/*
`timescale 1ns/1ps

module testbench;

    reg clk;
    reg clrn;

    integer cycle;

    //====================================================
    // DUT
    //====================================================
    soc_riscv dut (
        .clk  (clk),
        .clrn (clrn)
    );

    //====================================================
    // FLAGS
    //====================================================
    reg seen_last_input_write;
    reg seen_status_poll;
    reg seen_done;
    reg seen_out0_read;
    reg seen_out1_read;
    reg seen_out2_read;
    reg seen_out3_read;
    reg seen_ctr_lo_read;
    reg seen_ctr_hi_read;
    reg seen_init;
    reg seen_next;

    //====================================================
    // CLOCK : 100 MHz
    //====================================================
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    //====================================================
    // RESET
    //====================================================
    initial begin
        clrn = 1'b0;
        cycle = 0;
		  

        seen_last_input_write = 1'b0;
        seen_status_poll      = 1'b0;
        seen_done             = 1'b0;
        seen_out0_read        = 1'b0;
        seen_out1_read        = 1'b0;
        seen_out2_read        = 1'b0;
        seen_out3_read        = 1'b0;
        seen_ctr_lo_read      = 1'b0;
        seen_ctr_hi_read      = 1'b0;
        seen_init             = 1'b0;
        seen_next             = 1'b0;

        repeat (5) @(posedge clk);
        clrn = 1'b1;
    end

    //====================================================
    // CYCLE COUNTER
    //====================================================
    always @(posedge clk) begin
        if (!clrn)
            cycle <= 0;
        else
            cycle <= cycle + 1;
    end
	 initial begin
    $dumpfile("soc_full.vcd");

    $dumpvars(0, testbench);

    // CPU pipeline
    $dumpvars(0, testbench.dut.u_cpu);

    // AXI bridge
    $dumpvars(0, testbench.dut.u_bridge);

    // APB
    $dumpvars(0, testbench.dut.PSEL);
    $dumpvars(0, testbench.dut.PADDR);

    // ChaCha20 core
    $dumpvars(0, testbench.dut.u_chacha_core);

    $dumpon;
end

    //====================================================
    // LOAD PROGRAM HEX
    //====================================================
    initial begin
        $readmemh("program.hex", dut.u_cpu.if_stage.inst_mem.rom);
    end

    //====================================================
    // DUMP
    //====================================================
    initial begin
        $dumpfile("soc_riscv_full_chacha.vcd");
        $dumpvars(0, testbench);
    end

    //====================================================
    // CPU BUS MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.cpu_write) begin
                $display("[CPU-WR] cycle=%0d pc=%h addr=%h wdata=%h ready=%b",
                    cycle,
                    dut.pc,
                    dut.cpu_addr,
                    dut.cpu_wdata,
                    dut.cpu_ready
                );
            end

            if (dut.cpu_read) begin
                $display("[CPU-RD] cycle=%0d pc=%h addr=%h rdata=%h ready=%b",
                    cycle,
                    dut.pc,
                    dut.cpu_addr,
                    dut.cpu_rdata,
                    dut.cpu_ready
                );
            end
        end
    end

    //====================================================
    // AXI MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.axi_awvalid || dut.axi_wvalid || dut.axi_arvalid ||
                dut.axi_bvalid  || dut.axi_rvalid) begin

                $display("[AXI] cycle=%0d", cycle);
                $display("      AW: valid=%b ready=%b addr=%h",
                    dut.axi_awvalid, dut.axi_awready, dut.axi_awaddr);
                $display("      W : valid=%b ready=%b data=%h strb=%h",
                    dut.axi_wvalid, dut.axi_wready, dut.axi_wdata, dut.axi_wstrb);
                $display("      B : valid=%b ready=%b resp=%b",
                    dut.axi_bvalid, dut.axi_bready, dut.axi_bresp);
                $display("      AR: valid=%b ready=%b addr=%h",
                    dut.axi_arvalid, dut.axi_arready, dut.axi_araddr);
                $display("      R : valid=%b ready=%b data=%h resp=%b",
                    dut.axi_rvalid, dut.axi_rready, dut.axi_rdata, dut.axi_rresp);
            end
        end
    end

    //====================================================
    // APB MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.PSEL || dut.PENABLE) begin
                $display("[APB] cycle=%0d PSEL=%b PEN=%b PWRITE=%b PADDR=%h PWDATA=%h PRDATA=%h PREADY=%b PSLVERR=%b",
                    cycle,
                    dut.PSEL,
                    dut.PENABLE,
                    dut.PWRITE,
                    dut.PADDR,
                    dut.PWDATA,
                    dut.PRDATA,
                    dut.PREADY,
                    dut.PSLVERR
                );
            end
        end
    end

    //====================================================
    // CHACHA MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.chacha_init) begin
                seen_init <= 1'b1;
                $display("[CHACHA] INIT at cycle=%0d ctr=%h", cycle, dut.chacha_ctr);
            end

            if (dut.chacha_next) begin
                seen_next <= 1'b1;
                $display("[CHACHA] NEXT at cycle=%0d ctr=%h", cycle, dut.chacha_ctr);
            end

            if (dut.chacha_data_out_valid) begin
                $display("[CHACHA] DATA_OUT_VALID at cycle=%0d data_out[511:480]=%h data_out[31:0]=%h",
                    cycle,
                    dut.chacha_data_out[511:480],
                    dut.chacha_data_out[31:0]
                );
            end
        end
    end

    //====================================================
    // APB ADDRESS CHECK
    //====================================================
    always @(posedge clk) begin
        if (clrn && dut.PSEL && dut.PENABLE && dut.PREADY) begin

            // WRITE chỉ cho phép vùng input/config
            if (dut.PWRITE) begin
                if (!(dut.PADDR >= 32'h4000_0000 && dut.PADDR <= 32'h4000_003C)) begin
                    $display("ERROR: illegal APB WRITE addr=%h cycle=%0d", dut.PADDR, cycle);
                    $stop;
                end
            end

            // READ chỉ cho phép status / output / ctr
            if (!dut.PWRITE) begin
                if (!(
                    (dut.PADDR == 32'h4000_0040) ||
                    (dut.PADDR >= 32'h4000_0080 && dut.PADDR <= 32'h4000_00BC) ||
                    (dut.PADDR == 32'h4000_00C0) ||
                    (dut.PADDR == 32'h4000_00C4)
                )) begin
                    $display("ERROR: illegal APB READ addr=%h cycle=%0d", dut.PADDR, cycle);
                    $stop;
                end
            end

            if (dut.PSLVERR) begin
                $display("ERROR: PSLVERR asserted at addr=%h cycle=%0d", dut.PADDR, cycle);
                $stop;
            end
        end
    end

    //====================================================
    // FUNCTIONAL CHECK
    //====================================================
    always @(posedge clk) begin
        if (clrn && dut.PSEL && dut.PENABLE && dut.PREADY) begin

            if (dut.PWRITE && dut.PADDR == 32'h4000_003C) begin
                seen_last_input_write <= 1'b1;
                $display("OK: write DATA_IN15 (0x4000_003C) detected");
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0040) begin
                seen_status_poll <= 1'b1;
                $display("OK: status read PRDATA=%h", dut.PRDATA);

                // STATUS = {29'h0, busy, out_valid, chacha_ready}
                if (dut.PRDATA[1]) begin
                    seen_done <= 1'b1;
                    $display("OK: out_valid detected in STATUS");
                end
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0080) begin
                seen_out0_read <= 1'b1;
                $display("OK: DATA_OUT0 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0084) begin
                seen_out1_read <= 1'b1;
                $display("OK: DATA_OUT1 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0088) begin
                seen_out2_read <= 1'b1;
                $display("OK: DATA_OUT2 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_008C) begin
                seen_out3_read <= 1'b1;
                $display("OK: DATA_OUT3 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_00C0) begin
                seen_ctr_lo_read <= 1'b1;
                $display("OK: CTR_LO read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_00C4) begin
                seen_ctr_hi_read <= 1'b1;
                $display("OK: CTR_HI read = %h", dut.PRDATA);
            end
        end
    end

    //====================================================
    // TIMEOUT + FINAL CHECK
    //====================================================
    initial begin
        wait (clrn == 1'b1);

        repeat (2000) @(posedge clk);

        $display("==========================================");
        $display("FINAL CHECK");
        $display("seen_last_input_write = %b", seen_last_input_write);
        $display("seen_status_poll      = %b", seen_status_poll);
        $display("seen_done             = %b", seen_done);
        $display("seen_out0_read        = %b", seen_out0_read);
        $display("seen_out1_read        = %b", seen_out1_read);
        $display("seen_out2_read        = %b", seen_out2_read);
        $display("seen_out3_read        = %b", seen_out3_read);
        $display("seen_ctr_lo_read      = %b", seen_ctr_lo_read);
        $display("seen_ctr_hi_read      = %b", seen_ctr_hi_read);
        $display("seen_init             = %b", seen_init);
        $display("seen_next             = %b", seen_next);
        $display("==========================================");

        if (!seen_last_input_write) begin
            $display("FAIL: CPU never wrote 0x4000_003C");
            $stop;
        end

        if (!seen_status_poll) begin
            $display("FAIL: CPU never polled STATUS");
            $stop;
        end

        if (!seen_done) begin
            $display("FAIL: STATUS never showed out_valid");
            $stop;
        end

        if (!seen_out0_read || !seen_out1_read || !seen_out2_read || !seen_out3_read) begin
            $display("FAIL: CPU did not read enough DATA_OUT words");
            $stop;
        end

        if (!seen_ctr_lo_read || !seen_ctr_hi_read) begin
            $display("FAIL: CPU did not read CTR_LO / CTR_HI");
            $stop;
        end

        if (!seen_init && !seen_next) begin
            $display("FAIL: no chacha_init / chacha_next observed");
            $stop;
        end

        $display("PASS: full SoC path works.");
        $finish;
    end

always @(posedge clk) begin
    if (dut.u_chacha_core.data_out_valid) begin
        $display("w0  = %h", dut.u_chacha_core.data_out[31:0]);
        $display("w1  = %h", dut.u_chacha_core.data_out[63:32]);
        $display("w2  = %h", dut.u_chacha_core.data_out[95:64]);
        $display("w3  = %h", dut.u_chacha_core.data_out[127:96]);
        $display("w4  = %h", dut.u_chacha_core.data_out[159:128]);
        $display("w5  = %h", dut.u_chacha_core.data_out[191:160]);
        $display("w6  = %h", dut.u_chacha_core.data_out[223:192]);
        $display("w7  = %h", dut.u_chacha_core.data_out[255:224]);
        $display("w8  = %h", dut.u_chacha_core.data_out[287:256]);
        $display("w9  = %h", dut.u_chacha_core.data_out[319:288]);
        $display("w10 = %h", dut.u_chacha_core.data_out[351:320]);
        $display("w11 = %h", dut.u_chacha_core.data_out[383:352]);
        $display("w12 = %h", dut.u_chacha_core.data_out[415:384]);
        $display("w13 = %h", dut.u_chacha_core.data_out[447:416]);
        $display("w14 = %h", dut.u_chacha_core.data_out[479:448]);
        $display("w15 = %h", dut.u_chacha_core.data_out[511:480]);
    end
end
endmodule
*/
`timescale 1ns/1ps

module testbench;

    reg clk;
    reg clrn;

    reg trigger_valid;
    reg enable_trigger;

    integer cycle;

    //====================================================
    // DUT
    //====================================================
    soc_riscv dut (
        .clk           (clk),
        .clrn          (clrn),
        .trigger_valid (trigger_valid)
    );

    //====================================================
    // FLAGS
    //====================================================
    reg seen_last_input_write;
    reg seen_status_poll;
    reg seen_done;
    reg seen_out0_read;
    reg seen_out1_read;
    reg seen_out2_read;
    reg seen_out3_read;
    reg seen_ctr_lo_read;
    reg seen_ctr_hi_read;
    reg seen_init;
    reg seen_next;
    reg seen_access_denied;

    //====================================================
    // CLOCK : 100 MHz
    //====================================================
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    //====================================================
    // RESET
    //====================================================
    initial begin
        clrn = 1'b0;
        cycle = 0;

        trigger_valid  = 1'b0;
        enable_trigger = 1'b0;

        seen_last_input_write = 1'b0;
        seen_status_poll      = 1'b0;
        seen_done             = 1'b0;
        seen_out0_read        = 1'b0;
        seen_out1_read        = 1'b0;
        seen_out2_read        = 1'b0;
        seen_out3_read        = 1'b0;
        seen_ctr_lo_read      = 1'b0;
        seen_ctr_hi_read      = 1'b0;
        seen_init             = 1'b0;
        seen_next             = 1'b0;
        seen_access_denied    = 1'b0;

        if ($test$plusargs("TRIGGER")) begin
            enable_trigger = 1'b1;
        end

        repeat (5) @(posedge clk);
        clrn = 1'b1;
    end

    //====================================================
// TRIGGER CONTROL
//====================================================
initial begin
    wait (clrn == 1'b1);

    trigger_valid = 1'b0;

    if (enable_trigger) begin
        $display("==========================================");
        $display("TEST MODE: WITH TRIGGER");
        $display("==========================================");

        // Cho CPU chạy một vài chu kỳ trước khi mở quyền
        repeat (10) @(posedge clk);

        // Phát trigger ở cạnh xuống để DUT chắc chắn
        // đọc được trigger_valid = 1 tại cạnh lên kế tiếp
        @(negedge clk);
        trigger_valid = 1'b1;

        @(negedge clk);
        trigger_valid = 1'b0;
    end
    else begin
        $display("==========================================");
        $display("TEST MODE: NO TRIGGER");
        $display("==========================================");

        trigger_valid = 1'b0;
    end
end

    //====================================================
    // CYCLE COUNTER
    //====================================================
    always @(posedge clk) begin
        if (!clrn)
            cycle <= 0;
        else
            cycle <= cycle + 1;
    end

    //====================================================
    // LOAD PROGRAM HEX
    //====================================================
    initial begin
        $readmemh("program.hex", dut.u_cpu.if_stage.inst_mem.rom);
    end

    //====================================================
    // DUMP
    //====================================================
    initial begin
        $dumpfile("soc_riscv_secure_trigger.vcd");
        $dumpvars(0, testbench);

        $dumpvars(0, testbench.dut.u_cpu);
        $dumpvars(0, testbench.dut.u_cpu_axi);
        $dumpvars(0, testbench.dut.u_bridge);
        $dumpvars(0, testbench.dut.u_apb);
        $dumpvars(0, testbench.dut.u_chacha_core);

        $dumpon;
    end

    //====================================================
    // SECURE MODE MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (trigger_valid || dut.privileged_mode || dut.cpu_access_denied) begin
                $display("[SECURE] cycle=%0d trigger_valid=%b privileged_mode=%b access_denied=%b",
                    cycle,
                    trigger_valid,
                    dut.privileged_mode,
                    dut.cpu_access_denied
                );
            end

            if (dut.cpu_access_denied) begin
                seen_access_denied <= 1'b1;
            end
        end
    end

    //====================================================
    // CPU BUS MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.cpu_write) begin
                $display("[CPU-WR] cycle=%0d pc=%h addr=%h wdata=%h ready=%b",
                    cycle,
                    dut.pc,
                    dut.cpu_addr,
                    dut.cpu_wdata,
                    dut.cpu_ready
                );
            end

            if (dut.cpu_read) begin
                $display("[CPU-RD] cycle=%0d pc=%h addr=%h rdata=%h ready=%b",
                    cycle,
                    dut.pc,
                    dut.cpu_addr,
                    dut.cpu_rdata,
                    dut.cpu_ready
                );
            end
        end
    end

    //====================================================
    // GATED CPU BUS MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.gated_cpu_write || dut.gated_cpu_read) begin
                $display("[GATED-CPU] cycle=%0d write=%b read=%b addr=%h wdata=%h ready=%b",
                    cycle,
                    dut.gated_cpu_write,
                    dut.gated_cpu_read,
                    dut.gated_cpu_addr,
                    dut.gated_cpu_wdata,
                    dut.gated_cpu_ready
                );
            end
        end
    end

    //====================================================
    // AXI MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.axi_awvalid || dut.axi_wvalid || dut.axi_arvalid ||
                dut.axi_bvalid  || dut.axi_rvalid) begin

                $display("[AXI] cycle=%0d", cycle);
                $display("      AW: valid=%b ready=%b addr=%h",
                    dut.axi_awvalid, dut.axi_awready, dut.axi_awaddr);
                $display("      W : valid=%b ready=%b data=%h strb=%h",
                    dut.axi_wvalid, dut.axi_wready, dut.axi_wdata, dut.axi_wstrb);
                $display("      B : valid=%b ready=%b resp=%b",
                    dut.axi_bvalid, dut.axi_bready, dut.axi_bresp);
                $display("      AR: valid=%b ready=%b addr=%h",
                    dut.axi_arvalid, dut.axi_arready, dut.axi_araddr);
                $display("      R : valid=%b ready=%b data=%h resp=%b",
                    dut.axi_rvalid, dut.axi_rready, dut.axi_rdata, dut.axi_rresp);
            end
        end
    end

    //====================================================
    // APB MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.PSEL || dut.PENABLE) begin
                $display("[APB] cycle=%0d PSEL=%b PEN=%b PWRITE=%b PADDR=%h PWDATA=%h PRDATA=%h PREADY=%b PSLVERR=%b",
                    cycle,
                    dut.PSEL,
                    dut.PENABLE,
                    dut.PWRITE,
                    dut.PADDR,
                    dut.PWDATA,
                    dut.PRDATA,
                    dut.PREADY,
                    dut.PSLVERR
                );
            end
        end
    end

    //====================================================
    // CHACHA MONITOR
    //====================================================
    always @(posedge clk) begin
        if (clrn) begin
            if (dut.chacha_init) begin
                seen_init <= 1'b1;
                $display("[CHACHA] INIT at cycle=%0d ctr=%h", cycle, dut.chacha_ctr);
            end

            if (dut.chacha_next) begin
                seen_next <= 1'b1;
                $display("[CHACHA] NEXT at cycle=%0d ctr=%h", cycle, dut.chacha_ctr);
            end

            if (dut.chacha_data_out_valid) begin
                $display("[CHACHA] DATA_OUT_VALID at cycle=%0d data_out[511:480]=%h data_out[31:0]=%h",
                    cycle,
                    dut.chacha_data_out[511:480],
                    dut.chacha_data_out[31:0]
                );
            end
        end
    end

    //====================================================
    // APB ADDRESS CHECK
    //====================================================
    always @(posedge clk) begin
        if (clrn && dut.PSEL && dut.PENABLE && dut.PREADY) begin

            if (dut.PWRITE) begin
                if (!(dut.PADDR >= 32'h4000_0000 && dut.PADDR <= 32'h4000_003C)) begin
                    $display("ERROR: illegal APB WRITE addr=%h cycle=%0d", dut.PADDR, cycle);
                    $stop;
                end
            end

            if (!dut.PWRITE) begin
                if (!(
                    (dut.PADDR == 32'h4000_0040) ||
                    (dut.PADDR >= 32'h4000_0080 && dut.PADDR <= 32'h4000_00BC) ||
                    (dut.PADDR == 32'h4000_00C0) ||
                    (dut.PADDR == 32'h4000_00C4)
                )) begin
                    $display("ERROR: illegal APB READ addr=%h cycle=%0d", dut.PADDR, cycle);
                    $stop;
                end
            end

            if (dut.PSLVERR) begin
                $display("ERROR: PSLVERR asserted at addr=%h cycle=%0d", dut.PADDR, cycle);
                $stop;
            end
        end
    end

    //====================================================
    // FUNCTIONAL CHECK
    //====================================================
    always @(posedge clk) begin
        if (clrn && dut.PSEL && dut.PENABLE && dut.PREADY) begin

            if (dut.PWRITE && dut.PADDR == 32'h4000_003C) begin
                seen_last_input_write <= 1'b1;
                $display("OK: write DATA_IN15 (0x4000_003C) detected");
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0040) begin
                seen_status_poll <= 1'b1;
                $display("OK: status read PRDATA=%h", dut.PRDATA);

                if (dut.PRDATA[1]) begin
                    seen_done <= 1'b1;
                    $display("OK: out_valid detected in STATUS");
                end
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0080) begin
                seen_out0_read <= 1'b1;
                $display("OK: DATA_OUT0 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0084) begin
                seen_out1_read <= 1'b1;
                $display("OK: DATA_OUT1 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_0088) begin
                seen_out2_read <= 1'b1;
                $display("OK: DATA_OUT2 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_008C) begin
                seen_out3_read <= 1'b1;
                $display("OK: DATA_OUT3 read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_00C0) begin
                seen_ctr_lo_read <= 1'b1;
                $display("OK: CTR_LO read = %h", dut.PRDATA);
            end

            if (!dut.PWRITE && dut.PADDR == 32'h4000_00C4) begin
                seen_ctr_hi_read <= 1'b1;
                $display("OK: CTR_HI read = %h", dut.PRDATA);
            end
        end
    end

    //====================================================
    // PRINT CHACHA WORDS
    //====================================================
    always @(posedge clk) begin
        if (dut.u_chacha_core.data_out_valid) begin
            $display("w0  = %h", dut.u_chacha_core.data_out[31:0]);
            $display("w1  = %h", dut.u_chacha_core.data_out[63:32]);
            $display("w2  = %h", dut.u_chacha_core.data_out[95:64]);
            $display("w3  = %h", dut.u_chacha_core.data_out[127:96]);
            $display("w4  = %h", dut.u_chacha_core.data_out[159:128]);
            $display("w5  = %h", dut.u_chacha_core.data_out[191:160]);
            $display("w6  = %h", dut.u_chacha_core.data_out[223:192]);
            $display("w7  = %h", dut.u_chacha_core.data_out[255:224]);
            $display("w8  = %h", dut.u_chacha_core.data_out[287:256]);
            $display("w9  = %h", dut.u_chacha_core.data_out[319:288]);
            $display("w10 = %h", dut.u_chacha_core.data_out[351:320]);
            $display("w11 = %h", dut.u_chacha_core.data_out[383:352]);
            $display("w12 = %h", dut.u_chacha_core.data_out[415:384]);
            $display("w13 = %h", dut.u_chacha_core.data_out[447:416]);
            $display("w14 = %h", dut.u_chacha_core.data_out[479:448]);
            $display("w15 = %h", dut.u_chacha_core.data_out[511:480]);
        end
    end

    //====================================================
    // TIMEOUT + FINAL CHECK
    //====================================================
    initial begin
        wait (clrn == 1'b1);

        repeat (2000) @(posedge clk);

        $display("==========================================");
        $display("FINAL CHECK");
        $display("enable_trigger        = %b", enable_trigger);
        $display("privileged_mode       = %b", dut.privileged_mode);
        $display("seen_access_denied    = %b", seen_access_denied);
        $display("seen_last_input_write = %b", seen_last_input_write);
        $display("seen_status_poll      = %b", seen_status_poll);
        $display("seen_done             = %b", seen_done);
        $display("seen_out0_read        = %b", seen_out0_read);
        $display("seen_out1_read        = %b", seen_out1_read);
        $display("seen_out2_read        = %b", seen_out2_read);
        $display("seen_out3_read        = %b", seen_out3_read);
        $display("seen_ctr_lo_read      = %b", seen_ctr_lo_read);
        $display("seen_ctr_hi_read      = %b", seen_ctr_hi_read);
        $display("seen_init             = %b", seen_init);
        $display("seen_next             = %b", seen_next);
        $display("==========================================");

        if (enable_trigger) begin
            if (!seen_last_input_write) begin
                $display("FAIL: WITH TRIGGER but CPU never wrote 0x4000_003C");
                $stop;
            end

            if (!seen_status_poll) begin
                $display("FAIL: WITH TRIGGER but CPU never polled STATUS");
                $stop;
            end

            if (!seen_done) begin
                $display("FAIL: WITH TRIGGER but STATUS never showed out_valid");
                $stop;
            end

            if (!seen_out0_read || !seen_out1_read || !seen_out2_read || !seen_out3_read) begin
                $display("FAIL: WITH TRIGGER but CPU did not read enough DATA_OUT words");
                $stop;
            end

            if (!seen_ctr_lo_read || !seen_ctr_hi_read) begin
                $display("FAIL: WITH TRIGGER but CPU did not read CTR_LO / CTR_HI");
                $stop;
            end

            if (!seen_init && !seen_next) begin
                $display("FAIL: WITH TRIGGER but no chacha_init / chacha_next observed");
                $stop;
            end

            $display("PASS: WITH TRIGGER, full SoC path works.");
        end
        else begin
            if (!seen_access_denied) begin
                $display("FAIL: NO TRIGGER but access_denied was never asserted");
                $stop;
            end

            if (seen_last_input_write || seen_status_poll || seen_init || seen_next) begin
                $display("FAIL: NO TRIGGER but CPU still reached AXI/APB/ChaCha path");
                $stop;
            end

            $display("PASS: NO TRIGGER, CPU was blocked before AXI/APB.");
        end

        $finish;
    end

endmodule