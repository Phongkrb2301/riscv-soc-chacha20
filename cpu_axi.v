 /* module cpu_to_axi_bridge (
    input  wire        clk,
    input  wire        reset_n,
    // CPU-side custom bus interface
    input  wire [31:0] cpu_addr,
    input  wire [31:0] cpu_wdata,
    input  wire        cpu_write,
    input  wire        cpu_read,
    output reg  [31:0] cpu_rdata,
    output reg         cpu_ready,
    // AXI4-Lite Master Interface
    output reg  [31:0] axi_awaddr,
    output reg         axi_awvalid,
    input  wire        axi_awready,
    output reg  [31:0] axi_wdata,
    output reg  [3:0]  axi_wstrb,
    output reg         axi_wvalid,
    input  wire        axi_wready,
    input  wire [1:0]  axi_bresp,
    input  wire        axi_bvalid,
    output reg         axi_bready,
    output reg  [31:0] axi_araddr,
    output reg         axi_arvalid,
    input  wire        axi_arready,
    input  wire [31:0] axi_rdata,
    input  wire [1:0]  axi_rresp,
    input  wire        axi_rvalid,
    output reg         axi_rready
);

    // Định nghĩa state bằng `localparam` thay vì `typedef enum`
    localparam IDLE  = 3'b000;
    localparam ADDR  = 3'b001;
    localparam WRITE = 3'b010;
    localparam READ  = 3'b011;
    localparam RESP  = 3'b100;
    reg [31:0] ram [31:0];
    reg [2:0] state; // Khai báo state là reg 3-bit

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state       <= IDLE;
            axi_awvalid <= 0;
            axi_wvalid  <= 0;
            axi_arvalid <= 0;
            axi_bready  <= 0;
            axi_rready  <= 0;
            cpu_ready   <= 1;
        end else begin
            case (state)
                IDLE: begin
                    cpu_ready <= 0;
                    if (cpu_write) begin
                        axi_awaddr  <= cpu_addr;
                        axi_awvalid <= 1;
                        state       <= ADDR;
                        cpu_ready <= 0;
                    end else if(cpu_read)begin
                        axi_araddr  <= cpu_addr;
                        axi_arvalid <= 1;
                        state       <= ADDR;
                        cpu_ready <= 0;
		            end else begin
			            state <= IDLE;	
	                end
                end
                ADDR: begin
                    if (axi_awready && axi_awvalid) begin
                        axi_awvalid <= 0;
                        axi_wdata   <= cpu_wdata;
                        axi_wstrb   <= 4'b1111;
                        axi_wvalid  <= 1;
                        state       <= WRITE;
                    end else if (axi_arready && axi_arvalid) begin
                        axi_arvalid <= 0;
                        state       <= READ;
                    end
                end
                WRITE: begin
		            if (axi_wready && axi_wvalid)begin
			            axi_wvalid <= 0;
		            end	
                    if (!axi_awvalid && !axi_wvalid) begin
                        axi_bready <= 1;
                        state      <= RESP;
                    end
                end
                READ: begin
                    if (axi_rvalid) begin
                        cpu_rdata  <= axi_rdata;
                        axi_rready <= 1;
                        state      <= RESP;
                    end
                end
                RESP: begin
                    if (axi_bvalid && axi_bready) axi_bready <= 0;
                    if (axi_rvalid && axi_rready) axi_rready <= 0;
                    cpu_ready <= 1;
                    state     <= IDLE;
                end
            endcase
        end
    end
endmodule 
*/
/*module cpu_to_axi_bridge (
    input  wire        clk,
    input  wire        reset_n,

    // CPU-side custom bus interface
    input  wire [31:0] cpu_addr,
    input  wire [31:0] cpu_wdata,
    input  wire        cpu_write,
    input  wire        cpu_read,
    output reg  [31:0] cpu_rdata,
    output reg         cpu_ready,

    // AXI4-Lite Master Interface
    output reg  [31:0] axi_awaddr,
    output reg         axi_awvalid,
    input  wire        axi_awready,

    output reg  [31:0] axi_wdata,
    output reg  [3:0]  axi_wstrb,
    output reg         axi_wvalid,
    input  wire        axi_wready,

    input  wire [1:0]  axi_bresp,
    input  wire        axi_bvalid,
    output reg         axi_bready,

    output reg  [31:0] axi_araddr,
    output reg         axi_arvalid,
    input  wire        axi_arready,

    input  wire [31:0] axi_rdata,
    input  wire [1:0]  axi_rresp,
    input  wire        axi_rvalid,
    output reg         axi_rready
);

    localparam IDLE   = 3'd0,
               W_ADDR = 3'd1,
               W_DATA = 3'd2,
               W_RESP = 3'd3,
               R_ADDR = 3'd4,
               R_DATA = 3'd5;

    reg [2:0] state;

    reg        req_valid;
    reg        req_write;
    reg [31:0] req_addr;
    reg [31:0] req_wdata;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state       <= IDLE;

            req_valid   <= 1'b0;
            req_write   <= 1'b0;
            req_addr    <= 32'd0;
            req_wdata   <= 32'd0;

            axi_awaddr  <= 32'd0;
            axi_awvalid <= 1'b0;

            axi_wdata   <= 32'd0;
            axi_wstrb   <= 4'd0;
            axi_wvalid  <= 1'b0;

            axi_bready  <= 1'b0;

            axi_araddr  <= 32'd0;
            axi_arvalid <= 1'b0;

            axi_rready  <= 1'b0;

            cpu_rdata   <= 32'd0;
            cpu_ready   <= 1'b1;
        end else begin
            case (state)
                IDLE: begin
                    axi_awvalid <= 1'b0;
                    axi_wvalid  <= 1'b0;
                    axi_bready  <= 1'b0;
                    axi_arvalid <= 1'b0;
                    axi_rready  <= 1'b0;
                    axi_wstrb   <= 4'd0;

                    if (!req_valid && (cpu_write || cpu_read)) begin
                        req_valid <= 1'b1;
                        req_write <= cpu_write;
                        req_addr  <= cpu_addr;
                        req_wdata <= cpu_wdata;
                        cpu_ready <= 1'b0;
                    end

                    if (req_valid) begin
                        state <= req_write ? W_ADDR : R_ADDR;
                    end else begin
                        cpu_ready <= 1'b1;
                    end
                end

                W_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_awaddr  <= req_addr;
                    axi_awvalid <= 1'b1;

                    if (axi_awready) begin
                        axi_awvalid <= 1'b0;
                        state       <= W_DATA;
                    end
                end

               /* W_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_wdata  <= req_wdata;
                    axi_wstrb  <= 4'b1111;
                    axi_wvalid <= 1'b1;

                    if (axi_wready) begin
                        axi_wvalid <= 1'b0;
                        axi_wstrb  <= 4'b0000;
                        state      <= W_RESP;
                    end
                end 
					 W_DATA: begin
    cpu_ready  <= 1'b0;
    axi_wdata  <= req_wdata;
    axi_wstrb  <= 4'b1111;
    axi_wvalid <= 1'b1;
    axi_bready <= 1'b0;

    if (axi_wvalid && axi_wready) begin
        state <= W_RESP;
    end
end

              /*  W_RESP: begin
                    cpu_ready  <= 1'b0;
                    axi_bready <= 1'b1;

                    if (axi_bvalid) begin
                        axi_bready <= 1'b0;
                        req_valid  <= 1'b0;
                        cpu_ready  <= 1'b1;
                        state      <= IDLE;
                    end
                end */
	/*				 W_RESP: begin
    cpu_ready  <= 1'b0;
    axi_wvalid <= 1'b0;
    axi_wstrb  <= 4'b0000;
    axi_bready <= 1'b1;

    if (axi_bvalid && axi_bready) begin
        axi_bready <= 1'b0;
        req_valid  <= 1'b0;
        cpu_ready  <= 1'b1;
        state      <= IDLE;
    end
end

                R_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_araddr  <= req_addr;
                    axi_arvalid <= 1'b1;

                    if (axi_arready) begin
                        axi_arvalid <= 1'b0;
                        state       <= R_DATA;
                    end
                end

                R_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_rready <= 1'b1;

                    if (axi_rvalid) begin
                        cpu_rdata  <= axi_rdata;
                        axi_rready <= 1'b0;
                        req_valid  <= 1'b0;
                        cpu_ready  <= 1'b1;
                        state      <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule */
/* module cpu_to_axi_bridge (
    input  wire        clk,
    input  wire        reset_n,

    // CPU-side custom bus interface
    input  wire [31:0] cpu_addr,
    input  wire [31:0] cpu_wdata,
    input  wire        cpu_write,
    input  wire        cpu_read,
    output reg  [31:0] cpu_rdata,
    output reg         cpu_ready,

    // AXI4-Lite Master Interface
    output reg  [31:0] axi_awaddr,
    output reg         axi_awvalid,
    input  wire        axi_awready,

    output reg  [31:0] axi_wdata,
    output reg  [3:0]  axi_wstrb,
    output reg         axi_wvalid,
    input  wire        axi_wready,

    input  wire [1:0]  axi_bresp,
    input  wire        axi_bvalid,
    output reg         axi_bready,

    output reg  [31:0] axi_araddr,
    output reg         axi_arvalid,
    input  wire        axi_arready,

    input  wire [31:0] axi_rdata,
    input  wire [1:0]  axi_rresp,
    input  wire        axi_rvalid,
    output reg         axi_rready
);

    localparam IDLE   = 3'd0,
               W_ADDR = 3'd1,
               W_DATA = 3'd2,
               W_RESP = 3'd3,
               R_ADDR = 3'd4,
               R_DATA = 3'd5;

    reg [2:0] state;

    reg        req_valid;
    reg        req_write;
    reg [31:0] req_addr;
    reg [31:0] req_wdata;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state       <= IDLE;

            req_valid   <= 1'b0;
            req_write   <= 1'b0;
            req_addr    <= 32'd0;
            req_wdata   <= 32'd0;

            axi_awaddr  <= 32'd0;
            axi_awvalid <= 1'b0;

            axi_wdata   <= 32'd0;
            axi_wstrb   <= 4'd0;
            axi_wvalid  <= 1'b0;

            axi_bready  <= 1'b0;

            axi_araddr  <= 32'd0;
            axi_arvalid <= 1'b0;

            axi_rready  <= 1'b0;

            cpu_rdata   <= 32'd0;
            cpu_ready   <= 1'b1;
        end else begin
            case (state)
                IDLE: begin
                    axi_awvalid <= 1'b0;
                    axi_wvalid  <= 1'b0;
                    axi_bready  <= 1'b0;
                    axi_arvalid <= 1'b0;
                    axi_rready  <= 1'b0;
                    axi_wstrb   <= 4'd0;

                    if (state == IDLE && !req_valid && (cpu_write || cpu_read)) begin
    req_valid <= 1'b1;
    req_write <= cpu_write;
    req_addr  <= cpu_addr;
    req_wdata <= cpu_wdata;
    cpu_ready <= 1'b0;
en

                    if (req_valid) begin
                        state <= req_write ? W_ADDR : R_ADDR;
                    end else begin
                        cpu_ready <= 1'b1;
                    end
                end

                W_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_awaddr  <= req_addr;
                    axi_awvalid <= 1'b1;

                    if (axi_awready) begin
                        axi_awvalid <= 1'b0;
                        state       <= W_DATA;
                    end
                end

               /* W_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_wdata  <= req_wdata;
                    axi_wstrb  <= 4'b1111;
                    axi_wvalid <= 1'b1;

                    if (axi_wready) begin
                        axi_wvalid <= 1'b0;
                        axi_wstrb  <= 4'b0000;
                        state      <= W_RESP;
                    end
                end */
/*					 W_DATA: begin
    cpu_ready  <= 1'b0;
    axi_wdata  <= req_wdata;
    axi_wstrb  <= 4'b1111;
    axi_wvalid <= 1'b1;
    axi_bready <= 1'b0;

    if (axi_wvalid && axi_wready) begin
        state <= W_RESP;
    end
end

					 W_RESP: begin
    cpu_ready  <= 1'b0;
    axi_wvalid <= 1'b0;
    axi_wstrb  <= 4'b0000;
    axi_bready <= 1'b1;

    if (axi_bvalid && axi_bready) begin
        axi_bready <= 1'b0;
        req_valid  <= 1'b0;
        cpu_ready  <= 1'b1;
        state      <= IDLE;
    end
end

                R_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_araddr  <= req_addr;
                    axi_arvalid <= 1'b1;

                    if (axi_arready) begin
                        axi_arvalid <= 1'b0;
                        state       <= R_DATA;
                    end
                end

                R_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_rready <= 1'b1;

                    if (axi_rvalid) begin
                        cpu_rdata  <= axi_rdata;
                        axi_rready <= 1'b0;
                        req_valid  <= 1'b0;
                        cpu_ready  <= 1'b1;
                        state      <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule */
/* module cpu_to_axi_bridge (
    input  wire        clk,
    input  wire        reset_n,

    input  wire [31:0] cpu_addr,
    input  wire [31:0] cpu_wdata,
    input  wire        cpu_write,
    input  wire        cpu_read,
    output reg  [31:0] cpu_rdata,
    output reg         cpu_ready,

    output reg  [31:0] axi_awaddr,
    output reg         axi_awvalid,
    input  wire        axi_awready,

    output reg  [31:0] axi_wdata,
    output reg  [3:0]  axi_wstrb,
    output reg         axi_wvalid,
    input  wire        axi_wready,

    input  wire [1:0]  axi_bresp,
    input  wire        axi_bvalid,
    output reg         axi_bready,

    output reg  [31:0] axi_araddr,
    output reg         axi_arvalid,
    input  wire        axi_arready,

    input  wire [31:0] axi_rdata,
    input  wire [1:0]  axi_rresp,
    input  wire        axi_rvalid,
    output reg         axi_rready
);

    localparam IDLE   = 3'd0,
               W_ADDR = 3'd1,
               W_DATA = 3'd2,
               W_RESP = 3'd3,
               R_ADDR = 3'd4,
               R_DATA = 3'd5;

    reg [2:0] state;

    reg        req_valid;
    reg        req_write;
    reg [31:0] req_addr;
    reg [31:0] req_wdata;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state       <= IDLE;

            req_valid   <= 1'b0;
            req_write   <= 1'b0;
            req_addr    <= 32'd0;
            req_wdata   <= 32'd0;

            axi_awaddr  <= 32'd0;
            axi_awvalid <= 1'b0;

            axi_wdata   <= 32'd0;
            axi_wstrb   <= 4'd0;
            axi_wvalid  <= 1'b0;

            axi_bready  <= 1'b0;

            axi_araddr  <= 32'd0;
            axi_arvalid <= 1'b0;

            axi_rready  <= 1'b0;

            cpu_rdata   <= 32'd0;
            cpu_ready   <= 1'b1;
        end else begin
            case (state)
                IDLE: begin
                    axi_awvalid <= 1'b0;
                    axi_wvalid  <= 1'b0;
                    axi_bready  <= 1'b0;
                    axi_arvalid <= 1'b0;
                    axi_rready  <= 1'b0;
                    axi_wstrb   <= 4'd0;
                    cpu_ready   <= 1'b1;

                    if (!req_valid && cpu_write) begin
                        req_valid <= 1'b1;
                        req_write <= 1'b1;
                        req_addr  <= cpu_addr;
                        req_wdata <= cpu_wdata;
                        cpu_ready <= 1'b0;
                        state     <= W_ADDR;
                    end else if (!req_valid && cpu_read) begin
                        req_valid <= 1'b1;
                        req_write <= 1'b0;
                        req_addr  <= cpu_addr;
                        req_wdata <= 32'd0;
                        cpu_ready <= 1'b0;
                        state     <= R_ADDR;
                    end
                end

                W_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_awaddr  <= req_addr;
                    axi_awvalid <= 1'b1;

                    if (axi_awvalid && axi_awready) begin
                        axi_awvalid <= 1'b0;
                        state       <= W_DATA;
                    end
                end

                W_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_wdata  <= req_wdata;
                    axi_wstrb  <= 4'b1111;
                    axi_wvalid <= 1'b1;

                    if (axi_wvalid && axi_wready) begin
                        axi_wvalid <= 1'b0;
                        axi_wstrb  <= 4'b0000;
                        state      <= W_RESP;
                    end
                end

                W_RESP: begin
                    cpu_ready  <= 1'b0;
                    axi_bready <= 1'b1;

                    if (axi_bready && axi_bvalid) begin
                        axi_bready <= 1'b0;
                        req_valid  <= 1'b0;
                        cpu_ready  <= 1'b1;
                        state      <= IDLE;
                    end
                end

                R_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_araddr  <= req_addr;
                    axi_arvalid <= 1'b1;

                    if (axi_arvalid && axi_arready) begin
                        axi_arvalid <= 1'b0;
                        state       <= R_DATA;
                    end
                end

                R_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_rready <= 1'b1;

                    if (axi_rready && axi_rvalid) begin
                        cpu_rdata  <= axi_rdata;
                        axi_rready <= 1'b0;
                        req_valid  <= 1'b0;
                        cpu_ready  <= 1'b1;
                        state      <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule */
module cpu_to_axi_bridge (
    input  wire        clk,
    input  wire        reset_n,

    input  wire [31:0] cpu_addr,
    input  wire [31:0] cpu_wdata,
    input  wire        cpu_write,
    input  wire        cpu_read,
    output reg  [31:0] cpu_rdata,
    output reg         cpu_ready,

    output reg  [31:0] axi_awaddr,
    output reg         axi_awvalid,
    input  wire        axi_awready,

    output reg  [31:0] axi_wdata,
    output reg  [3:0]  axi_wstrb,
    output reg         axi_wvalid,
    input  wire        axi_wready,

    input  wire [1:0]  axi_bresp,
    input  wire        axi_bvalid,
    output reg         axi_bready,

    output reg  [31:0] axi_araddr,
    output reg         axi_arvalid,
    input  wire        axi_arready,

    input  wire [31:0] axi_rdata,
    input  wire [1:0]  axi_rresp,
    input  wire        axi_rvalid,
    output reg         axi_rready
);

    localparam IDLE   = 3'd0,
               W_ADDR = 3'd1,
               W_DATA = 3'd2,
               W_RESP = 3'd3,
               R_ADDR = 3'd4,
               R_DATA = 3'd5;

    reg [2:0] state;

    reg        req_valid;
    reg        req_write;
    reg [31:0] req_addr;
    reg [31:0] req_wdata;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state       <= IDLE;

            req_valid   <= 1'b0;
            req_write   <= 1'b0;
            req_addr    <= 32'd0;
            req_wdata   <= 32'd0;

            axi_awaddr  <= 32'd0;
            axi_awvalid <= 1'b0;

            axi_wdata   <= 32'd0;
            axi_wstrb   <= 4'd0;
            axi_wvalid  <= 1'b0;

            axi_bready  <= 1'b0;

            axi_araddr  <= 32'd0;
            axi_arvalid <= 1'b0;

            axi_rready  <= 1'b0;

            cpu_rdata   <= 32'd0;
            cpu_ready   <= 1'b1;
        end else begin
            case (state)
                IDLE: begin
                    axi_awvalid <= 1'b0;
                    axi_wvalid  <= 1'b0;
                    axi_bready  <= 1'b0;
                    axi_arvalid <= 1'b0;
                    axi_rready  <= 1'b0;
                    axi_wstrb   <= 4'd0;
                    cpu_ready   <= 1'b1;

                    if (!req_valid && cpu_write) begin
                        req_valid <= 1'b1;
                        req_write <= 1'b1;
                        req_addr  <= cpu_addr;
                        req_wdata <= cpu_wdata;
                        cpu_ready <= 1'b0;
                        state     <= W_ADDR;
                    end else if (!req_valid && cpu_read) begin
                        req_valid <= 1'b1;
                        req_write <= 1'b0;
                        req_addr  <= cpu_addr;
                        req_wdata <= 32'd0;
                        cpu_ready <= 1'b0;
                        state     <= R_ADDR;
                    end
                end

                W_ADDR: begin
    cpu_ready   <= 1'b0;
    axi_awaddr  <= req_addr;
    axi_awvalid <= 1'b1;

    if (axi_awvalid && axi_awready) begin
        axi_awvalid <= 1'b0;
        state       <= W_DATA;
    end
end

               W_DATA: begin
    cpu_ready  <= 1'b0;
    axi_wdata  <= req_wdata;
    axi_wstrb  <= 4'b1111;
    axi_wvalid <= 1'b1;

    if (axi_wvalid && axi_wready) begin
        axi_wvalid <= 1'b0;
        axi_wstrb  <= 4'b0000;
        state      <= W_RESP;
    end
end

                W_RESP: begin
    cpu_ready  <= 1'b0;
    axi_bready <= 1'b1;

    if (axi_bready && axi_bvalid) begin
        axi_bready <= 1'b0;
        req_valid  <= 1'b0;
        cpu_ready  <= 1'b1;
        state      <= IDLE;
    end
end

                R_ADDR: begin
                    cpu_ready   <= 1'b0;
                    axi_araddr  <= req_addr;
                    axi_arvalid <= 1'b1;

                    if (axi_arvalid && axi_arready) begin
                        axi_arvalid <= 1'b0;
                        state       <= R_DATA;
                    end
                end

                R_DATA: begin
                    cpu_ready  <= 1'b0;
                    axi_rready <= 1'b1;

                    if (axi_rready && axi_rvalid) begin
                        cpu_rdata  <= axi_rdata;
                        axi_rready <= 1'b0;
                        req_valid  <= 1'b0;
                        cpu_ready  <= 1'b1;
                        state      <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule