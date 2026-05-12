module mux4x32(a0, a1, a2, a3, s, y); // 4-to-1 multiplexer, 32-bit
    input [31:0] a0, a1, a2, a3;      // Inputs, 32 bits
    input [3:0] s;                    // Input, 4 bits for one-hot encoding
    output [31:0] y;                  // Output, 32 bits

    function [31:0] select;           // Function name (=return value, 32 bits)
        input [31:0] a0, a1, a2, a3;  // Notice the order of the input arguments
        input [3:0] s;                // Notice the order of the input arguments
        begin
            case (s)                  // Cases:
                4'b0001: select = a0; // If (s==0001) return value = a0
                4'b0010: select = a1; // If (s==0010) return value = a1
                4'b0100: select = a2; // If (s==0100) return value = a2
                4'b1000: select = a3; // If (s==1000) return value = a3
                default: select = a0; // Default case
            endcase
        end
    endfunction

    assign y = select(a0, a1, a2, a3, s); // Call the function with parameters
endmodule

