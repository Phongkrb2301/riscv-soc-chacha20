module key_trigger_onepulse (
    input  wire clk,
    input  wire rst_n,
    input  wire key_n,
    output wire trigger_valid
);

    reg key_meta;
    reg key_sync;
    reg key_sync_d;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_meta   <= 1'b1;
            key_sync   <= 1'b1;
            key_sync_d <= 1'b1;
        end
        else begin
            key_meta   <= key_n;
            key_sync   <= key_meta;
            key_sync_d <= key_sync;
        end
    end

    assign trigger_valid = key_sync_d & ~key_sync;

endmodule