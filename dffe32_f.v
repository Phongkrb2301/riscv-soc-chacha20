/*module dffe32_f (
    input  [31:0] d,    // 32-bit dữ liệu đầu vào
    input         clk,  // Tín hiệu clock
    input         clrn, // Tín hiệu reset chủ động mức thấp
    input         e,    // Tín hiệu enable
    input         flush,// Tín hiệu flush
    output reg [31:0] q // Đầu ra 32-bit
);

    // Reset bất đồng bộ
    always @(negedge clrn) begin
        if (!clrn)
            q <= 32'd0;
    end

    // Logic đồng bộ
    always @(posedge clk) begin
        if (flush)
            q <= 32'd0;  // Xóa dữ liệu khi flush
        else if (e)
            q <= d;      // Cập nhật giá trị khi enable
    end 

endmodule */
/* module dffe32_f (
    input  [31:0] d,
    input         clk,
    input         clrn,
    input         e,
    input         flush,
    output reg [31:0] q
);
    always @(posedge clk or negedge clrn) begin
        if (!clrn)
            q <= 32'd0;
        else if (flush)
            q <= 32'd0;
        else if (e)
            q <= d;
    end
endmodule
*/
module dffe32_f (
    input  [31:0] d,
    input         clk,
    input         clrn,
    input         e,
    input         flush,
    output reg [31:0] q
);
    always @(posedge clk or negedge clrn) begin
        if (!clrn)
            q <= 32'h00000013;
        else if (flush)
            q <= 32'h00000013; // đây là lệnh nop 
        else if (e)
            q <= d;
    end
endmodule


