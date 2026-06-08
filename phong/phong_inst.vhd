	component phong is
		port (
			clk_clk                                                        : in  std_logic                     := 'X';             -- clk
			reset_reset_n                                                  : in  std_logic                     := 'X';             -- reset_n
			riscv_imem_wdata_external_connection_export                    : out std_logic_vector(31 downto 0);                    -- export
			riscv_imem_we_external_connection_export                       : out std_logic;                                        -- export
			riscv_run_external_connection_export                           : out std_logic;                                        -- export
			riscv_imem_rdata_external_connection_export                    : in  std_logic_vector(31 downto 0) := (others => 'X'); -- export
			riscv_imem_addr_external_connection_external_connection_export : out std_logic_vector(5 downto 0)                      -- export
		);
	end component phong;

	u0 : component phong
		port map (
			clk_clk                                                        => CONNECTED_TO_clk_clk,                                                        --                                                     clk.clk
			reset_reset_n                                                  => CONNECTED_TO_reset_reset_n,                                                  --                                                   reset.reset_n
			riscv_imem_wdata_external_connection_export                    => CONNECTED_TO_riscv_imem_wdata_external_connection_export,                    --                    riscv_imem_wdata_external_connection.export
			riscv_imem_we_external_connection_export                       => CONNECTED_TO_riscv_imem_we_external_connection_export,                       --                       riscv_imem_we_external_connection.export
			riscv_run_external_connection_export                           => CONNECTED_TO_riscv_run_external_connection_export,                           --                           riscv_run_external_connection.export
			riscv_imem_rdata_external_connection_export                    => CONNECTED_TO_riscv_imem_rdata_external_connection_export,                    --                    riscv_imem_rdata_external_connection.export
			riscv_imem_addr_external_connection_external_connection_export => CONNECTED_TO_riscv_imem_addr_external_connection_external_connection_export  -- riscv_imem_addr_external_connection_external_connection.export
		);

