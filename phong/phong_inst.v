	phong u0 (
		.clk_clk                                                        (<connected-to-clk_clk>),                                                        //                                                     clk.clk
		.reset_reset_n                                                  (<connected-to-reset_reset_n>),                                                  //                                                   reset.reset_n
		.riscv_imem_wdata_external_connection_export                    (<connected-to-riscv_imem_wdata_external_connection_export>),                    //                    riscv_imem_wdata_external_connection.export
		.riscv_imem_we_external_connection_export                       (<connected-to-riscv_imem_we_external_connection_export>),                       //                       riscv_imem_we_external_connection.export
		.riscv_run_external_connection_export                           (<connected-to-riscv_run_external_connection_export>),                           //                           riscv_run_external_connection.export
		.riscv_imem_rdata_external_connection_export                    (<connected-to-riscv_imem_rdata_external_connection_export>),                    //                    riscv_imem_rdata_external_connection.export
		.riscv_imem_addr_external_connection_external_connection_export (<connected-to-riscv_imem_addr_external_connection_external_connection_export>)  // riscv_imem_addr_external_connection_external_connection.export
	);

