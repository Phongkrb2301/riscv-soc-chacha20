module rv32_alu(a, b, aluc, res, z);
    input [31:0] a, b;
    input [3:0] aluc;
    output reg [31:0] res;
    output reg z;
    
    wire [31:0] addsub_result;  
    reg sub_internal;           

    addsub32 addsub_instance (
        .a(a),
        .b(b),
        .sub(sub_internal),   
        .s(addsub_result) 
    );

    always @(*) begin
        case(aluc)
            4'b0000: begin
                sub_internal = 0;
                res = addsub_result;
                z = 1'b0;
            end
            4'b0001: begin
                sub_internal = 1;
                res = addsub_result;
                z = 1'b0;
            end
            4'b0010:begin
                res = a << b;
                z = 1'b0;
            end
            4'b0011:begin
                if($signed(a) < $signed(b)) res = 32'd1;
                else res = 32'd0;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b0100:begin
                if(a < b) res = 32'd1;
                else res = 32'd0;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b0101:begin
                res = a ^ b;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b0110:begin
                res = a >> b;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b0111:begin
                res = a >>> b;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b1000:begin
                res = a | b;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b1001:begin
                res = a & b;
                z = 1'b0;
                sub_internal = 0;
            end
            4'b1010:begin
                if(a == b) z = 1'b1;
                else z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
            4'b1011:begin
                if(a != b) z = 1'b1;
                else z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
            4'b1100:begin
                if($signed(a) < $signed(b)) z = 1'b1;
                else z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
            4'b1101:begin
                if($signed(a) >= $signed(b)) z = 1'b1;
                else z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
            4'b1110:begin
                if(a < b) z = 1'b1;
                else z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
            4'b1111:begin
                if(a >= b) z = 1'b1;
                else z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
            default: begin
                z = 1'b0;
                res = 32'd0;
                sub_internal = 0;
            end
        endcase
    end
endmodule

