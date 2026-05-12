module axi_ram_slave (
    input  wire        clk,
    input  wire        reset_n,

    // WRITE ADDRESS CHANNEL
    input  wire [31:0] axi_awaddr,
    input  wire        axi_awvalid,
    output reg         axi_awready,

    // WRITE DATA CHANNEL
    input  wire [31:0] axi_wdata,
    input  wire [3:0]  axi_wstrb,
    input  wire        axi_wvalid,
    output reg         axi_wready,

    // WRITE RESPONSE CHANNEL
    output reg  [1:0]  axi_bresp,
    output reg         axi_bvalid,
    input  wire        axi_bready,

    // READ ADDRESS CHANNEL
    input  wire [31:0] axi_araddr,
    input  wire        axi_arvalid,
    output reg         axi_arready,

    // READ DATA CHANNEL
    output reg  [31:0] axi_rdata,
    output reg  [1:0]  axi_rresp,
    output reg         axi_rvalid,
    input  wire        axi_rready
);

    reg [31:0] ram [0:31];

    // latch địa chỉ
    reg [31:0] awaddr_reg;
    reg [31:0] araddr_reg;

    integer i;

    //-----------------------------------------
    // RESET + INIT
    //-----------------------------------------
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            axi_awready <= 0;
            axi_wready  <= 0;
            axi_bvalid  <= 0;
            axi_bresp   <= 2'b00;

            axi_arready <= 0;
            axi_rvalid  <= 0;
            axi_rresp   <= 2'b00;

            for (i = 0; i < 32; i = i + 1)
                ram[i] <= 0;
        end else begin

            //-----------------------------------------
            // WRITE ADDRESS
            //-----------------------------------------
            if (axi_awvalid && !axi_awready) begin
                axi_awready <= 1;
                awaddr_reg  <= axi_awaddr;
            end else begin
                axi_awready <= 0;
            end

            //-----------------------------------------
            // WRITE DATA
            //-----------------------------------------
            if (axi_wvalid && !axi_wready) begin
                axi_wready <= 1;

                // ghi RAM
                ram[awaddr_reg[6:2]] <= axi_wdata;

                // chuẩn AXI: write xong → phát response
                axi_bvalid <= 1;
                axi_bresp  <= 2'b00; // OKAY
            end else begin
                axi_wready <= 0;
            end

            //-----------------------------------------
            // WRITE RESPONSE
            //-----------------------------------------
            if (axi_bvalid && axi_bready) begin
                axi_bvalid <= 0;
            end

            //-----------------------------------------
            // READ ADDRESS
            //-----------------------------------------
            if (axi_arvalid && !axi_arready) begin
                axi_arready <= 1;
                araddr_reg  <= axi_araddr;

                axi_rdata  <= ram[axi_araddr[6:2]];
                axi_rvalid <= 1;
                axi_rresp  <= 2'b00;
            end else begin
                axi_arready <= 0;
            end

            //-----------------------------------------
            // READ DATA
            //-----------------------------------------
            if (axi_rvalid && axi_rready) begin
                axi_rvalid <= 0;
            end
        end
    end

endmodule