module cpu_to_ahb_bridge (
    input  wire        clk,
    input  wire        reset_n,

    // CPU-side custom bus interface
    input  wire [31:0] cpu_addr,
    input  wire [31:0] cpu_wdata,
    input  wire        cpu_write,
    input  wire        cpu_read,
    output reg  [31:0] cpu_rdata,
    output reg         cpu_ready,

    // AHB Master Interface
    output reg  [31:0] HADDR,
    output reg  [1:0]  HTRANS,
    output reg         HWRITE,
    output reg  [2:0]  HSIZE,
    output reg  [2:0]  HBURST,
    output reg  [31:0] HWDATA,
    input  wire [31:0] HRDATA,
    input  wire        HREADY,
    input  wire [1:0]  HRESP
);

    localparam IDLE  = 2'b00;
    localparam SETUP = 2'b01;
    localparam WAIT  = 2'b10;

    reg [1:0] state;
    reg       is_read;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state     <= IDLE;
            cpu_ready <= 1'b1;
            cpu_rdata <= 32'd0;

            HADDR     <= 32'd0;
            HTRANS    <= 2'b00; // IDLE
            HWRITE    <= 1'b0;
            HSIZE     <= 3'b010; // 32-bit
            HBURST    <= 3'b000; // SINGLE
            HWDATA    <= 32'd0;

            is_read   <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    cpu_ready <= 1'b1;
                    HTRANS    <= 2'b00; // IDLE

                    if (cpu_write) begin
                        cpu_ready <= 1'b0;
                        HADDR     <= cpu_addr;
                        HWRITE    <= 1'b1;
                        HSIZE     <= 3'b010; // word
                        HBURST    <= 3'b000; // single
                        HWDATA    <= cpu_wdata;
                        HTRANS    <= 2'b10; // NONSEQ
                        is_read   <= 1'b0;
                        state     <= WAIT;
                    end
                    else if (cpu_read) begin
                        cpu_ready <= 1'b0;
                        HADDR     <= cpu_addr;
                        HWRITE    <= 1'b0;
                        HSIZE     <= 3'b010;
                        HBURST    <= 3'b000;
                        HTRANS    <= 2'b10; // NONSEQ
                        is_read   <= 1'b1;
                        state     <= WAIT;
                    end
                end

                WAIT: begin
                    if (HREADY) begin
                        if (is_read) begin
                            cpu_rdata <= HRDATA;
                        end
                        HTRANS    <= 2'b00; // trở về IDLE
                        cpu_ready <= 1'b1;
                        state     <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule