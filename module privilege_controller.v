module privilege_controller (
    input  wire clk,
    input  wire rst_n,
    input  wire trigger_valid,
    input  wire exit_privileged,
    output reg  privileged_mode
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            privileged_mode <= 1'b0;
        else begin
            if (trigger_valid)
                privileged_mode <= 1'b1;
            else if (exit_privileged)
                privileged_mode <= 1'b0;
        end
    end

endmodule