/* module apb_slave (
    input  wire        RSTN,
    input  wire        PCLK,
    input  wire        PWRITE,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire [31:0] PADDR,
    input  wire [31:0] PWDATA,
    output reg         PREADY,
    output reg [31:0]  PRDATA,
    output reg         PSLVERR
);

    // 8 thanh ghi 32-bit
    reg [31:0] mem [0:7];
    integer k;

    // word-aligned address: 0x00, 0x04, 0x08, ...
    wire [2:0] word_addr;
    assign word_addr = PADDR[4:2];

    // access hợp lệ khi vào APB access phase
    wire apb_access;
    assign apb_access = PSEL && PENABLE;

    always @(posedge PCLK or negedge RSTN) begin
        if (!RSTN) begin
            for (k = 0; k < 8; k = k + 1) begin
                mem[k] <= 32'h0000_0000;
            end

            PREADY  <= 1'b0;
            PRDATA  <= 32'h0000_0000;
            PSLVERR <= 1'b0;
        end else begin
            // mặc định mỗi chu kỳ
            PREADY  <= 1'b0;
            PSLVERR <= 1'b0;

            if (apb_access) begin
                PREADY <= 1'b1;

                // chỉ cho phép địa chỉ word-aligned trong 8 thanh ghi
                if (PADDR[1:0] != 2'b00) begin
                    PSLVERR <= 1'b1;
                end else if (word_addr > 3'd7) begin
                    PSLVERR <= 1'b1;
                end else if (PWRITE) begin
                    mem[word_addr] <= PWDATA;
                end else begin
                    PRDATA <= mem[word_addr];
                end
            end
        end
    end

endmodule */
/* module apb_slave (
    input  wire        RSTN,
    input  wire        PCLK,
    input  wire        PWRITE,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire [31:0] PADDR,
    input  wire [31:0] PWDATA,
    output reg         PREADY,
    output reg [31:0]  PRDATA,
    output reg         PSLVERR
);

    reg [31:0] mem [0:7];
    integer k;

    localparam BASE_ADDR = 32'h4000_0010;

    wire apb_access;
    wire addr_aligned;
    wire addr_in_range;
    wire [31:0] addr_offset;
    wire [2:0] reg_index;

    assign apb_access   = PSEL && PENABLE;
    assign addr_aligned = (PADDR[1:0] == 2'b00);
    assign addr_offset  = PADDR - BASE_ADDR;
    assign addr_in_range = (PADDR >= BASE_ADDR) && (PADDR < (BASE_ADDR + 32'd32));
    assign reg_index    = addr_offset[4:2];

    always @(posedge PCLK or negedge RSTN) begin
        if (!RSTN) begin
            for (k = 0; k < 8; k = k + 1) begin
                mem[k] <= 32'h0000_0000;
            end

            PREADY  <= 1'b0;
            PRDATA  <= 32'h0000_0000;
            PSLVERR <= 1'b0;
        end else begin
            PREADY  <= 1'b0;
            PSLVERR <= 1'b0;

            if (apb_access) begin
                PREADY <= 1'b1;

                if (!addr_aligned) begin
                    PSLVERR <= 1'b1;
                end else if (!addr_in_range) begin
                    PSLVERR <= 1'b1;
                end else if (PWRITE) begin
                    mem[reg_index] <= PWDATA;
                end else begin
                    PRDATA <= mem[reg_index];
                end
            end
        end
    end

endmodule */
/* module apb_slave (
    input  wire        RSTN,
    input  wire        PCLK,
    input  wire        PWRITE,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire [31:0] PADDR,
    input  wire [31:0] PWDATA,
    output reg         PREADY,
    output reg [31:0]  PRDATA,
    output reg         PSLVERR
);

    reg [31:0] mem [0:11];
    integer k;

    localparam BASE_ADDR = 32'h4000_0000;
    localparam END_ADDR  = 32'h4000_002C;

    wire        apb_access;
    wire        addr_aligned;
    wire        addr_in_range;
    wire [31:0] addr_offset;
    wire [3:0]  reg_index;

    assign apb_access    = PSEL && PENABLE;
    assign addr_aligned  = (PADDR[1:0] == 2'b00);
    assign addr_offset   = PADDR - BASE_ADDR;
    assign addr_in_range = (PADDR >= BASE_ADDR) && (PADDR <= END_ADDR);
    assign reg_index     = addr_offset[5:2];

    always @(posedge PCLK or negedge RSTN) begin
        if (!RSTN) begin
            for (k = 0; k < 12; k = k + 1)
                mem[k] <= 32'h0000_0000;

            PREADY  <= 1'b0;
            PRDATA  <= 32'h0000_0000;
            PSLVERR <= 1'b0;
        end else begin
            PREADY  <= 1'b0;
            PSLVERR <= 1'b0;

            if (apb_access) begin
                PREADY <= 1'b1;

                if (!addr_aligned || !addr_in_range) begin
                    PSLVERR <= 1'b1;
                end else if (PWRITE) begin
                    mem[reg_index] <= PWDATA;
                end else begin
                    PRDATA <= mem[reg_index];
                end
            end
        end
    end

endmodule
*/
/*
module apb_slave (
    input  wire        RSTN,
    input  wire        PCLK,
    input  wire        PWRITE,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire [31:0] PADDR,
    input  wire [31:0] PWDATA,
    output wire        PREADY,
    output reg  [31:0] PRDATA,
    output wire        PSLVERR
);

    reg [31:0] mem [0:11];
    integer k;

    localparam BASE_ADDR = 32'h4000_0000;
    localparam END_ADDR  = 32'h4000_002C;

    wire        apb_access;
    wire        addr_aligned;
    wire        addr_in_range;
    wire [31:0] addr_offset;
    wire [3:0]  reg_index;

    assign apb_access    = PSEL && PENABLE;
    assign addr_aligned  = (PADDR[1:0] == 2'b00);
    assign addr_offset   = PADDR - BASE_ADDR;
    assign addr_in_range = (PADDR >= BASE_ADDR) && (PADDR <= END_ADDR);
    assign reg_index     = addr_offset[5:2];

    // zero-wait: vào access là ready luôn
    assign PREADY  = apb_access;

    // báo lỗi ngay trong access nếu địa chỉ sai
    assign PSLVERR = apb_access && (!addr_aligned || !addr_in_range);

    // read combinational
    always @(*) begin
        if (apb_access && !PWRITE && addr_aligned && addr_in_range)
            PRDATA = mem[reg_index];
        else
            PRDATA = 32'h0000_0000;
    end

    // write synchronous
    always @(posedge PCLK or negedge RSTN) begin
        if (!RSTN) begin
            for (k = 0; k < 12; k = k + 1)
                mem[k] <= 32'h0000_0000;
        end
        else if (apb_access && PWRITE && addr_aligned && addr_in_range) begin
            mem[reg_index] <= PWDATA;
        end
    end

endmodule
*/
module apb_slave (
    input  wire         RSTN,
    input  wire         PCLK,
    input  wire         PWRITE,
    input  wire         PSEL,
    input  wire         PENABLE,
    input  wire [31:0]  PADDR,
    input  wire [31:0]  PWDATA,
    output wire         PREADY,
    output reg  [31:0]  PRDATA,
    output wire         PSLVERR,

    //========================================
    // Interface sang chacha_core
    //========================================
    output wire         chacha_init,
    output wire         chacha_next,
    output wire [255:0] chacha_key,
    output wire         chacha_keylen,
    output wire [63:0]  chacha_iv,
    output wire [63:0]  chacha_ctr,
    output wire [4:0]   chacha_rounds,
    output wire [511:0] chacha_data_in,

    input  wire         chacha_ready,
    input  wire [511:0] chacha_data_out,
    input  wire         chacha_data_out_valid
);

    integer i;

    //==================================================
    // Address map
    //==================================================
    localparam ADDR_IN_BASE   = 32'h4000_0000; // DATA_IN0  ~ DATA_IN15
    localparam ADDR_IN_LAST   = 32'h4000_003C;

    localparam ADDR_STATUS    = 32'h4000_0040; // status

    localparam ADDR_OUT_BASE  = 32'h4000_0080; // DATA_OUT0 ~ DATA_OUT15
    localparam ADDR_OUT_LAST  = 32'h4000_00BC;

    localparam ADDR_CTR_LO    = 32'h4000_00C0; // optional debug
    localparam ADDR_CTR_HI    = 32'h4000_00C4;

    localparam ADDR_FIRST     = ADDR_IN_BASE;
    localparam ADDR_LAST      = ADDR_CTR_HI;

    //==================================================
    // Internal secure config
    //==================================================
    localparam [255:0] INTERNAL_KEY = {
        32'h00112233, 32'h44556677, 32'h8899aabb, 32'hccddeeff,
        32'h01234567, 32'h89abcdef, 32'hfedcba98, 32'h76543210
    };

    localparam [63:0] INTERNAL_IV      = 64'h11223344_55667788;
    localparam        INTERNAL_KEYLEN  = 1'b1;   // 1 = 256-bit
    localparam [4:0]  INTERNAL_ROUNDS  = 5'd20;  // ChaCha20

    //==================================================
    // APB common
    //==================================================
    wire apb_access;
    wire addr_aligned;
    wire addr_in_range;

    wire wr_en;
    wire rd_en;

    assign apb_access    = PSEL && PENABLE;
    assign addr_aligned  = (PADDR[1:0] == 2'b00);
    assign addr_in_range = (PADDR >= ADDR_FIRST) && (PADDR <= ADDR_LAST);

    assign wr_en = apb_access &&  PWRITE && addr_aligned && addr_in_range;
    assign rd_en = apb_access && !PWRITE && addr_aligned && addr_in_range;

    // zero-wait APB
    assign PREADY = apb_access;

    //==================================================
    // Region decode
    //==================================================
    wire in_window_hit;
    wire out_window_hit;
    wire status_hit;
    wire ctr_lo_hit;
    wire ctr_hi_hit;

    assign in_window_hit  = (PADDR >= ADDR_IN_BASE)  && (PADDR <= ADDR_IN_LAST);
    assign out_window_hit = (PADDR >= ADDR_OUT_BASE) && (PADDR <= ADDR_OUT_LAST);
    assign status_hit     = (PADDR == ADDR_STATUS);
    assign ctr_lo_hit     = (PADDR == ADDR_CTR_LO);
    assign ctr_hi_hit     = (PADDR == ADDR_CTR_HI);

    wire [3:0] in_index;
    wire [3:0] out_index;

    assign in_index  = (PADDR - ADDR_IN_BASE)  >> 2;
    assign out_index = (PADDR - ADDR_OUT_BASE) >> 2;

    //==================================================
    // Access permission
    // - input:  write-only
    // - status: read-only
    // - output: read-only
    // - ctr:    read-only
    //==================================================
    wire valid_write_region;
    wire valid_read_region;

    assign valid_write_region = in_window_hit;
    assign valid_read_region  = status_hit || out_window_hit || ctr_lo_hit || ctr_hi_hit;

    assign PSLVERR = apb_access &&
                     (
                       !addr_aligned ||
                       !addr_in_range ||
                       (PWRITE  && !valid_write_region) ||
                       (!PWRITE && !valid_read_region)
                     );

    //==================================================
    // Internal registers
    //==================================================
    reg [31:0] data_in_reg  [0:15];
    reg [31:0] data_out_reg [0:15];

    reg        start_pulse;
    reg        first_block;
    reg        busy;
    reg        out_valid;

    reg [63:0] internal_ctr;

    //==================================================
    // Write path + control
    // - input là write-only
    // - busy thì không cho ghi input
    // - ghi DATA_IN15 thì auto-start
    //==================================================
    always @(posedge PCLK or negedge RSTN) begin
        if (!RSTN) begin
            for (i = 0; i < 16; i = i + 1) begin
                data_in_reg[i]  <= 32'h0000_0000;
                data_out_reg[i] <= 32'h0000_0000;
            end

            start_pulse  <= 1'b0;
            first_block  <= 1'b1;
            busy         <= 1'b0;
            out_valid    <= 1'b0;
            internal_ctr <= 64'h0000_0000_0000_0000;
        end
        else begin
            start_pulse <= 1'b0;

            if (wr_en && valid_write_region && !PSLVERR && !busy) begin
                data_in_reg[in_index] <= PWDATA;

                if (PADDR == ADDR_IN_LAST) begin
                    start_pulse <= 1'b1;
                    busy        <= 1'b1;
                    out_valid   <= 1'b0;
                end
            end

            if (chacha_data_out_valid) begin
                data_out_reg[ 0] <= chacha_data_out[511:480];
                data_out_reg[ 1] <= chacha_data_out[479:448];
                data_out_reg[ 2] <= chacha_data_out[447:416];
                data_out_reg[ 3] <= chacha_data_out[415:384];
                data_out_reg[ 4] <= chacha_data_out[383:352];
                data_out_reg[ 5] <= chacha_data_out[351:320];
                data_out_reg[ 6] <= chacha_data_out[319:288];
                data_out_reg[ 7] <= chacha_data_out[287:256];
                data_out_reg[ 8] <= chacha_data_out[255:224];
                data_out_reg[ 9] <= chacha_data_out[223:192];
                data_out_reg[10] <= chacha_data_out[191:160];
                data_out_reg[11] <= chacha_data_out[159:128];
                data_out_reg[12] <= chacha_data_out[127:96];
                data_out_reg[13] <= chacha_data_out[95:64];
                data_out_reg[14] <= chacha_data_out[63:32];
                data_out_reg[15] <= chacha_data_out[31:0];

                busy         <= 1'b0;
                out_valid    <= 1'b1;
                internal_ctr <= internal_ctr + 64'd1;

                if (first_block)
                    first_block <= 1'b0;
            end
        end
    end

    //==================================================
    // Read mux
    // - input region không read-back
    //==================================================
    always @(*) begin
        PRDATA = 32'h0000_0000;

        if (rd_en && valid_read_region && !PSLVERR) begin
            if (status_hit) begin
                PRDATA = {29'h0, busy, out_valid, chacha_ready};
            end
            else if (ctr_lo_hit) begin
                PRDATA = internal_ctr[31:0];
            end
            else if (ctr_hi_hit) begin
                PRDATA = internal_ctr[63:32];
            end
            else if (out_window_hit) begin
                PRDATA = data_out_reg[out_index];
            end
            else begin
                PRDATA = 32'h0000_0000;
            end
        end
    end

    //==================================================
    // Pack input block sang chacha_core
    //==================================================
    assign chacha_data_in = {
        data_in_reg[0],  data_in_reg[1],  data_in_reg[2],  data_in_reg[3],
        data_in_reg[4],  data_in_reg[5],  data_in_reg[6],  data_in_reg[7],
        data_in_reg[8],  data_in_reg[9],  data_in_reg[10], data_in_reg[11],
        data_in_reg[12], data_in_reg[13], data_in_reg[14], data_in_reg[15]
    };

    //==================================================
    // Control sang core
    //==================================================
    assign chacha_init   = start_pulse &&  first_block;
    assign chacha_next   = start_pulse && !first_block;

    assign chacha_key    = INTERNAL_KEY;
    assign chacha_keylen = INTERNAL_KEYLEN;
    assign chacha_iv     = INTERNAL_IV;
    assign chacha_ctr    = internal_ctr;
    assign chacha_rounds = INTERNAL_ROUNDS;

endmodule