
module phong (
	clk_clk,
	reset_reset_n,
	riscv_imem_wdata_external_connection_export,
	riscv_imem_we_external_connection_export,
	riscv_run_external_connection_export,
	riscv_imem_rdata_external_connection_export,
	riscv_imem_addr_external_connection_external_connection_export);	

	input		clk_clk;
	input		reset_reset_n;
	output	[31:0]	riscv_imem_wdata_external_connection_export;
	output		riscv_imem_we_external_connection_export;
	output		riscv_run_external_connection_export;
	input	[31:0]	riscv_imem_rdata_external_connection_export;
	output	[5:0]	riscv_imem_addr_external_connection_external_connection_export;
endmodule
