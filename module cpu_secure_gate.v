module cpu_secure_gate (
    input  wire        privileged_mode,

    input  wire [31:0] cpu_addr_in,
    input  wire [31:0] cpu_wdata_in,
    input  wire        cpu_write_in,
    input  wire        cpu_read_in,

    output wire [31:0] cpu_addr_out,
    output wire [31:0] cpu_wdata_out,
    output wire        cpu_write_out,
    output wire        cpu_read_out,

    input  wire [31:0] bus_rdata_in,
    input  wire        bus_ready_in,

    output wire [31:0] cpu_rdata_out,
    output wire        cpu_ready_out,

    output wire        access_denied
);

    wire cpu_request;

    assign cpu_request = cpu_write_in | cpu_read_in;

    // Khi chưa privileged: không cho request xuống AXI/APB
    assign cpu_addr_out  = privileged_mode ? cpu_addr_in  : 32'd0;
    assign cpu_wdata_out = privileged_mode ? cpu_wdata_in : 32'd0;
    assign cpu_write_out = privileged_mode ? cpu_write_in : 1'b0;
    assign cpu_read_out  = privileged_mode ? cpu_read_in  : 1'b0;

    // Khi chưa privileged, CPU không đọc được dữ liệu trả về
    assign cpu_rdata_out = privileged_mode ? bus_rdata_in : 32'd0;

    // Khi CPU yêu cầu truy cập nhưng chưa privileged:
    // giữ ready = 0 để pipeline đứng lại tại giao dịch đó
    assign cpu_ready_out = privileged_mode ? bus_ready_in :
                           cpu_request     ? 1'b0 :
                                             1'b1;

    assign access_denied = cpu_request && !privileged_mode;

endmodule