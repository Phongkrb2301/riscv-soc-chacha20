/*`timescale 1ns / 1ps
module bridge(

input clk,res_n,

input arvalid,
input [1:0]arburst,
input [3:0]arlen,
input [4:0]araddr,
output arready,
output reg [15:0]rdata,
output rresp,rlast,
input rready,
output rvalid,

input awvalid,
input [4:0]awaddr,
output awready,
input [3:0]awlen,
input [1:0]awburst,

input wvalid,
input [15:0]wdata,
output wready,
input wlast,

input bready,
output bvalid,
output bresp,

output [2:0]PADDR,
output reg [15:0]PWDATA,
input [15:0]PRDATA,
output PWRITE,PENABLE,PSEL1,PSEL2,PSEL3,PSEL4,
input PREADY
    );
    
    parameter IDLE = 4'b0000,SETUP_M = 4'b0001,SETUP_S = 4'b0010,
              ACCESS_S = 4'b0011,PREACCESS_M = 4'b0100,ACCESS_M = 4'b0101,
              WSETUP_M =4'b0110,WPREACCESS_M = 4'b0111,WACCESS_M = 4'b1000,
              WTERMINATE = 4'b1001,WSETUP_S = 4'b1010,WACCESS_S = 4'b1011;
    reg [3:0]current_state,next_state=IDLE;
    reg [1:0]DWREQ = 0;
    reg [12:0]burst;
    reg [3:0]lenS;
    reg [3:0]lenM;
    reg [4:0]addr;
    reg [15:0]DDATA[15:0];
    reg [2:0]DADDR = 0;
    integer i = 0;
    reg last;
    
//    initial
//      begin
//        DDATA[0] = 16'h00;
//        DDATA[1] = 16'h00;
//        DDATA[2] = 16'h00;
//        DDATA[3] = 16'h00;
//        DDATA[4] = 16'h00;
//        DDATA[5] = 16'h00;
//        DDATA[6] = 16'h00;
//      end 
    
    always@(posedge clk,negedge res_n)
    begin
      if(!res_n)
        current_state <= IDLE;
      else 
        current_state <= next_state;
    end
    
    
    always@(arvalid,current_state,rready,PREADY,awvalid,wvalid)
    begin
      case(current_state)
        IDLE : begin
                 i = 0;
                 last = 0;
                 rdata = 0;
                 DWREQ = 0;
                 PWDATA = 0;
                 if(arvalid)
                   begin
                     next_state <= SETUP_M; 
                     DWREQ = 2'b01;
                   end
                 else if(awvalid)
                   begin
                     next_state <= WSETUP_M;

                   end
                 else
                     next_state <=IDLE;   
               end
               
        WSETUP_M : begin
                     if(awvalid)
                     begin
                       addr = awaddr;
                       burst = awburst;
                       lenS = awlen + 1;
                       lenM = awlen + 1;
                       DADDR = addr % 8;
                       next_state <= WPREACCESS_M;
                     end
                     else 
                       next_state <= IDLE;  
                   end 
                   
        WPREACCESS_M : begin
                         if(wvalid)
                           next_state <= WACCESS_M;
                         else 
                           next_state <= WPREACCESS_M;
                       end      
        
        WACCESS_M : begin
                   if(lenM != 4'd0)
                     begin
                       if(wlast)
                         next_state <= WTERMINATE;
                       else 
                         next_state <= WPREACCESS_M;
                       DDATA[i] = wdata;
                       case(burst)
                         2'b00: i = i;
                         2'b01: i = i + 1;
                         default : i = i;
                       endcase
                       lenM = lenM - 1; 
                     end
                   else 
                     next_state <= WTERMINATE;
                 end 
               
        WTERMINATE : begin
                       if(bready)
                         begin
                           next_state <= WSETUP_S;
                           DWREQ = 2'b11;
                         end
                       else 
                         next_state <= WTERMINATE;
                     end
              
        WSETUP_S : begin
                     next_state <= WACCESS_S;
                   end
                
        WACCESS_S : begin
                      if(PREADY)
                        begin
                          if(lenS != 4'd0)
                            begin
                              if(lenS == 4'd1)
                                next_state <= IDLE;
                              else 
                                next_state <= WSETUP_S;
                              i = i - 1;
                              DADDR = DADDR + 1;
                              PWDATA = DDATA[i];
                              lenS = lenS - 1;
                               
                            end
                        end
                      else 
                        next_state <= IDLE;
                    end
              
        SETUP_M : begin
                    if(arvalid)
                    begin
                      addr = araddr;
                      burst = arburst;
                      lenS = arlen; 
                      lenM = arlen + 1;
                      DADDR = addr % 8;
                      next_state <= SETUP_S;
                    end 
                    else 
                      next_state <= IDLE;                  
                  end
        
        SETUP_S : begin
                    if(PREADY)
                      begin
                        DDATA[i] = PRDATA;
                        next_state <= ACCESS_S;
                      end 
                    else 
                      next_state <= SETUP_S;
                  end  
                  
        ACCESS_S : begin
                     if(lenS != 0)
                       begin
                         case(burst)
                         2'b00 : DADDR = DADDR;
                         2'b01 : DADDR = DADDR + 1;
                         default : DADDR = DADDR;
                         endcase 
                       lenS = lenS - 1;
                       i = i + 1;
                       next_state <= SETUP_S; 
                       end
                     else 
                       next_state <= PREACCESS_M;
                   end
                   
        PREACCESS_M : begin
                        if(rready)
                          next_state <= ACCESS_M;
                        else 
                          next_state <= PREACCESS_M; 
                      end 
                      
        ACCESS_M : begin
                     if(lenM != 0)
                       begin
                         if(lenM == 4'd1)
                           begin
                             last = 1;
                             next_state <= IDLE;
                           end
                         else 
                           next_state <= PREACCESS_M;
                         rdata = DDATA[i];
                         i = i - 1;
                         lenM = lenM - 1;
                       end
                     else 
                       next_state <= IDLE;
                   end
        
        default : next_state <= IDLE;
         
      endcase 
    end
    
    assign arready = (current_state == SETUP_M);
    assign PADDR = DWREQ[0] ? DADDR : 3'd0;
    assign PSEL1 = (current_state == SETUP_M || current_state == SETUP_S || current_state == ACCESS_S || current_state == WSETUP_S || current_state == WACCESS_S)?((addr >= 5'b00000 && addr <= 5'b00111) ? 1 : 0) : 0;
    assign PSEL2 = (current_state == SETUP_M || current_state == SETUP_S || current_state == ACCESS_S || current_state == WSETUP_S || current_state == WACCESS_S)?((addr >= 5'b01000 && addr <= 5'b01111) ? 1 : 0) : 0;
    assign PSEL3 = (current_state == SETUP_M || current_state == SETUP_S || current_state == ACCESS_S || current_state == WSETUP_S || current_state == WACCESS_S)?((addr >= 5'b10000 && addr <= 5'b10111) ? 1 : 0) : 0;
    assign PSEL4 = (current_state == SETUP_M || current_state == SETUP_S || current_state == ACCESS_S || current_state == WSETUP_S || current_state == WACCESS_S)?((addr >= 5'b11000 && addr <= 5'b11111) ? 1 : 0) : 0;
    assign PWRITE = (DWREQ[1] && (PSEL1 || PSEL2 || PSEL3 || PSEL4));
    assign PENABLE = (current_state == SETUP_S || current_state == ACCESS_S || current_state == WACCESS_S);
    assign rresp = (current_state == ACCESS_M);
    assign rlast = (rresp && last);
    assign rvalid = (current_state == ACCESS_M);
    assign awready = (current_state == WSETUP_M);
    assign wready = (current_state == WACCESS_M);
    assign bvalid = (current_state == WTERMINATE);
    assign bresp = (current_state == WTERMINATE);
    
endmodule
*/
/* module bridge32 (
    input  wire        clk,
    input  wire        res_n,

    //================ AXI4-Lite READ ADDRESS =================
    input  wire        arvalid,
    input  wire [31:0] araddr,
    output reg         arready,

    //================ AXI4-Lite READ DATA ====================
    output reg  [31:0] rdata,
    output wire [1:0]  rresp,
    input  wire        rready,
    output reg         rvalid,

    //================ AXI4-Lite WRITE ADDRESS ================
    input  wire        awvalid,
    input  wire [31:0] awaddr,
    output reg         awready,

    //================ AXI4-Lite WRITE DATA ===================
    input  wire        wvalid,
    input  wire [31:0] wdata,
    input  wire [3:0]  wstrb,
    output reg         wready,

    //================ AXI4-Lite WRITE RESPONSE ===============
    input  wire        bready,
    output reg         bvalid,
    output wire [1:0]  bresp,

    //================ APB ====================================
    output reg  [31:0] PADDR,
    output reg  [31:0] PWDATA,
    input  wire [31:0] PRDATA,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL,
    input  wire        PREADY,
    input  wire        PSLVERR
);

    localparam IDLE         = 3'd0,
               WRITE_ADDR   = 3'd1,
               WRITE_DATA   = 3'd2,
               WRITE_SETUP  = 3'd3,
               WRITE_ACCESS = 3'd4,
               WRITE_RESP   = 3'd5,
               READ_SETUP   = 3'd6,
               READ_ACCESS  = 3'd7;

    reg [2:0]  state;
    reg [31:0] addr_latched;
    reg [31:0] wdata_latched;
    reg [3:0]  wstrb_latched;
    reg [1:0]  bresp_reg;
    reg [1:0]  rresp_reg;

    integer i;

    assign bresp = bresp_reg;
    assign rresp = rresp_reg;

    always @(posedge clk or negedge res_n) begin
        if (!res_n) begin
            state         <= IDLE;

            arready       <= 1'b0;
            awready       <= 1'b0;
            wready        <= 1'b0;
            rvalid        <= 1'b0;
            bvalid        <= 1'b0;

            rdata         <= 32'd0;
            bresp_reg     <= 2'b00;
            rresp_reg     <= 2'b00;

            PADDR         <= 32'd0;
            PWDATA        <= 32'd0;
            PWRITE        <= 1'b0;
            PENABLE       <= 1'b0;
            PSEL          <= 1'b0;

            addr_latched  <= 32'd0;
            wdata_latched <= 32'd0;
            wstrb_latched <= 4'd0;
        end else begin
            arready <= 1'b0;
            awready <= 1'b0;
            wready  <= 1'b0;

            case (state)
                IDLE: begin
                    rvalid    <= 1'b0;
                    bvalid    <= 1'b0;
                    bresp_reg <= 2'b00;
                    rresp_reg <= 2'b00;

                    PSEL      <= 1'b0;
                    PENABLE   <= 1'b0;
                    PWRITE    <= 1'b0;

                    if (awvalid) begin
                        awready <= 1'b1;
                        addr_latched <= {awaddr[31:2], 2'b00};
                        state <= WRITE_DATA;
                    end else if (arvalid) begin
                        arready <= 1'b1;
                        addr_latched <= {araddr[31:2], 2'b00};
                        state <= READ_SETUP;
                    end
                end

                WRITE_DATA: begin
                    wready <= 1'b1;
                    if (wvalid) begin
                        wdata_latched <= wdata;
                        wstrb_latched <= wstrb;
                        state <= WRITE_SETUP;
                    end 
                end

                WRITE_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    for (i = 0; i < 4; i = i + 1) begin
                        if (wstrb_latched[i])
                            PWDATA[i*8 +: 8] <= wdata_latched[i*8 +: 8];
                        else
                            PWDATA[i*8 +: 8] <= 8'h00;
                    end

                    state <= WRITE_ACCESS;
                end

                WRITE_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        bresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        bvalid    <= 1'b1;
                        state     <= WRITE_RESP;
                    end
                end

                WRITE_RESP: begin
                    if (bready) begin
                        bvalid <= 1'b0;
                        PWRITE <= 1'b0;
                        state  <= IDLE;
                    end
                end

                READ_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;
                    state   <= READ_ACCESS;
                end

                READ_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        rdata     <= PRDATA;
                        rresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        rvalid    <= 1'b1;
                        state     <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule */
/* module bridge32 (
    input  wire        clk,
    input  wire        res_n,

    //================ AXI4-Lite READ ADDRESS =================
    input  wire        arvalid,
    input  wire [31:0] araddr,
    output reg         arready,

    //================ AXI4-Lite READ DATA ====================
    output reg  [31:0] rdata,
    output wire [1:0]  rresp,
    input  wire        rready,
    output reg         rvalid,

    //================ AXI4-Lite WRITE ADDRESS ================
    input  wire        awvalid,
    input  wire [31:0] awaddr,
    output reg         awready,

    //================ AXI4-Lite WRITE DATA ===================
    input  wire        wvalid,
    input  wire [31:0] wdata,
    input  wire [3:0]  wstrb,
    output reg         wready,

    //================ AXI4-Lite WRITE RESPONSE ===============
    input  wire        bready,
    output reg         bvalid,
    output wire [1:0]  bresp,

    //================ APB ====================================
    output reg  [31:0] PADDR,
    output reg  [31:0] PWDATA,
    input  wire [31:0] PRDATA,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL,
    input  wire        PREADY,
    input  wire        PSLVERR
);

    localparam IDLE         = 3'd0,
               WRITE_ADDR   = 3'd1,
               WRITE_DATA   = 3'd2,
               WRITE_SETUP  = 3'd3,
               WRITE_ACCESS = 3'd4,
               WRITE_RESP   = 3'd5,
               READ_SETUP   = 3'd6,
               READ_ACCESS  = 3'd7;

    reg [2:0]  state;
    reg [31:0] addr_latched;
    reg [31:0] wdata_latched;
    reg [3:0]  wstrb_latched;
    reg [1:0]  bresp_reg;
    reg [1:0]  rresp_reg;

    integer i;

    assign bresp = bresp_reg;
    assign rresp = rresp_reg;

    always @(posedge clk or negedge res_n) begin
        if (!res_n) begin
            state         <= IDLE;

            arready       <= 1'b0;
            awready       <= 1'b0;
            wready        <= 1'b0;
            rvalid        <= 1'b0;
            bvalid        <= 1'b0;

            rdata         <= 32'd0;
            bresp_reg     <= 2'b00;
            rresp_reg     <= 2'b00;

            PADDR         <= 32'd0;
            PWDATA        <= 32'd0;
            PWRITE        <= 1'b0;
            PENABLE       <= 1'b0;
            PSEL          <= 1'b0;

            addr_latched  <= 32'd0;
            wdata_latched <= 32'd0;
            wstrb_latched <= 4'd0;
        end else begin
            arready <= 1'b0;
            awready <= 1'b0;
            wready  <= 1'b0;

            case (state)
                IDLE: begin
                    rvalid    <= 1'b0;
                    
                    bresp_reg <= 2'b00;
                    rresp_reg <= 2'b00;

                    PSEL      <= 1'b0;
                    PENABLE   <= 1'b0;
                    PWRITE    <= 1'b0;

                    if (awvalid) begin
                        awready <= 1'b1;
                        addr_latched <= {awaddr[31:2], 2'b00};
                        state <= WRITE_DATA;
                    end else if (arvalid) begin
                        arready <= 1'b1;
                        addr_latched <= {araddr[31:2], 2'b00};
                        state <= READ_SETUP;
                    end
                end

                WRITE_DATA: begin
                    wready <= 1'b1;
                    if (wvalid) begin
                        wdata_latched <= wdata;
                        wstrb_latched <= wstrb;
                        state <= WRITE_SETUP;
                    end 
                end

                WRITE_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    for (i = 0; i < 4; i = i + 1) begin
                        if (wstrb_latched[i])
                            PWDATA[i*8 +: 8] <= wdata_latched[i*8 +: 8];
                        else
                            PWDATA[i*8 +: 8] <= 8'h00;
                    end

                    state <= WRITE_ACCESS;
                end

               WRITE_ACCESS: begin
    PADDR   <= addr_latched;
    PWRITE  <= 1'b1;
    PSEL    <= 1'b1;
    PENABLE <= 1'b1;

    if (PREADY) begin
        PSEL      <= 1'b0;
        PENABLE   <= 1'b0;

        bresp_reg <= PSLVERR ? 2'b10 : 2'b00;

        // ⚠️ chỉ set nếu chưa valid
        if (!bvalid)
            bvalid <= 1'b1;

        state <= WRITE_RESP;
    end
end

              
					 WRITE_RESP: begin
    // giữ bvalid cho đến khi handshake xong
    if (bvalid && bready) begin
        bvalid <= 1'b0;
        PWRITE <= 1'b0;
        state  <= IDLE;
    end
end
 
                READ_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;
                    state   <= READ_ACCESS;
                end

                READ_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        rdata     <= PRDATA;
                        rresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        rvalid    <= 1'b1;
                        state     <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule */
/* 
module bridge32 (
    input  wire        clk,
    input  wire        res_n,

    //================ AXI4-Lite READ ADDRESS =================
    input  wire        arvalid,
    input  wire [31:0] araddr,
    output reg         arready,

    //================ AXI4-Lite READ DATA ====================
    output reg  [31:0] rdata,
    output wire [1:0]  rresp,
    input  wire        rready,
    output reg         rvalid,

    //================ AXI4-Lite WRITE ADDRESS ================
    input  wire        awvalid,
    input  wire [31:0] awaddr,
    output reg         awready,

    //================ AXI4-Lite WRITE DATA ===================
    input  wire        wvalid,
    input  wire [31:0] wdata,
    input  wire [3:0]  wstrb,
    output reg         wready,

    //================ AXI4-Lite WRITE RESPONSE ===============
    input  wire        bready,
    output reg         bvalid,
    output wire [1:0]  bresp,

    //================ APB ====================================
    output reg  [31:0] PADDR,
    output reg  [31:0] PWDATA,
    input  wire [31:0] PRDATA,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL,
    input  wire        PREADY,
    input  wire        PSLVERR
);

    localparam IDLE         = 3'd0,
               WRITE_ADDR   = 3'd1,
               WRITE_DATA   = 3'd2,
               WRITE_SETUP  = 3'd3,
               WRITE_ACCESS = 3'd4,
               WRITE_RESP   = 3'd5,
               READ_SETUP   = 3'd6,
               READ_ACCESS  = 3'd7;

    reg [2:0]  state;
    reg [31:0] addr_latched;
    reg [31:0] wdata_latched;
    reg [3:0]  wstrb_latched;
    reg [1:0]  bresp_reg;
    reg [1:0]  rresp_reg;

    integer i;

    assign bresp = bresp_reg;
    assign rresp = rresp_reg;

    always @(posedge clk or negedge res_n) begin
        if (!res_n) begin
            state         <= IDLE;

            arready       <= 1'b0;
            awready       <= 1'b0;
            wready        <= 1'b0;
            rvalid        <= 1'b0;
            bvalid        <= 1'b0;

            rdata         <= 32'd0;
            bresp_reg     <= 2'b00;
            rresp_reg     <= 2'b00;

            PADDR         <= 32'd0;
            PWDATA        <= 32'd0;
            PWRITE        <= 1'b0;
            PENABLE       <= 1'b0;
            PSEL          <= 1'b0;

            addr_latched  <= 32'd0;
            wdata_latched <= 32'd0;
            wstrb_latched <= 4'd0;
        end else begin
            arready <= 1'b0;
            awready <= 1'b0;
            wready  <= 1'b0;

            case (state)
                IDLE: begin
                    rvalid    <= 1'b0;
                    
                    bresp_reg <= 2'b00;
                    rresp_reg <= 2'b00;

                    PSEL      <= 1'b0;
                    PENABLE   <= 1'b0;
                    PWRITE    <= 1'b0;

                    if (awvalid) begin
                        awready <= 1'b1;
                        addr_latched <= {awaddr[31:2], 2'b00};
                        state <= WRITE_DATA;
                    end else if (arvalid) begin
                        arready <= 1'b1;
                        addr_latched <= {araddr[31:2], 2'b00};
                        state <= READ_SETUP;
                    end
                end

                WRITE_DATA: begin
                    wready <= 1'b1;
                    if (wvalid) begin
                        wdata_latched <= wdata;
                        wstrb_latched <= wstrb;
                        state <= WRITE_SETUP;
                    end 
                end

                WRITE_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    for (i = 0; i < 4; i = i + 1) begin
                        if (wstrb_latched[i])
                            PWDATA[i*8 +: 8] <= wdata_latched[i*8 +: 8];
                        else
                            PWDATA[i*8 +: 8] <= 8'h00;
                    end

                    state <= WRITE_ACCESS;
                end

    WRITE_ACCESS: begin
    PADDR   <= addr_latched;
    PWRITE  <= 1'b1;
    PSEL    <= 1'b1;
    PENABLE <= 1'b1;

    if (PREADY) begin
        PSEL      <= 1'b0;
        PENABLE   <= 1'b0;
        bresp_reg <= PSLVERR ? 2'b10 : 2'b00;
        bvalid    <= 1'b1;
        state     <= WRITE_RESP;
    end
end

WRITE_RESP: begin
    if (bvalid && bready) begin
        bvalid  <= 1'b0;
        PWRITE  <= 1'b0;
        state   <= IDLE;
    end
end
 
                READ_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;
                    state   <= READ_ACCESS;
                end

                READ_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        rdata     <= PRDATA;
                        rresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        rvalid    <= 1'b1;
                        state     <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule */
/* module bridge32 (
    input  wire        clk,
    input  wire        res_n,

    //================ AXI4-Lite READ ADDRESS =================
    input  wire        arvalid,
    input  wire [31:0] araddr,
    output reg         arready,

    //================ AXI4-Lite READ DATA ====================
    output reg  [31:0] rdata,
    output wire [1:0]  rresp,
    input  wire        rready,
    output reg         rvalid,

    //================ AXI4-Lite WRITE ADDRESS ================
    input  wire        awvalid,
    input  wire [31:0] awaddr,
    output reg         awready,

    //================ AXI4-Lite WRITE DATA ===================
    input  wire [31:0] wdata,
    input  wire [3:0]  wstrb,
    input  wire        wvalid,
    output reg         wready,

    //================ AXI4-Lite WRITE RESPONSE ===============
    input  wire        bready,
    output reg         bvalid,
    output wire [1:0]  bresp,

    //================ APB ====================================
    output reg  [31:0] PADDR,
    output reg  [31:0] PWDATA,
    input  wire [31:0] PRDATA,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL,
    input  wire        PREADY,
    input  wire        PSLVERR
);

    localparam IDLE         = 4'd0,
               WRITE_DATA   = 4'd1,
               WRITE_SETUP  = 4'd2,
               WRITE_ACCESS = 4'd3,
               WRITE_RESP   = 4'd4,
               READ_SETUP   = 4'd5,
               READ_ACCESS  = 4'd6,
               READ_RESP    = 4'd7;

    reg [3:0]  state;
    reg [31:0] addr_latched;
    reg [31:0] wdata_latched;
    reg [3:0]  wstrb_latched;
    reg [1:0]  bresp_reg;
    reg [1:0]  rresp_reg;

    integer i;

    assign bresp = bresp_reg;
    assign rresp = rresp_reg;

    always @(posedge clk or negedge res_n) begin
        if (!res_n) begin
            state         <= IDLE;

            arready       <= 1'b0;
            awready       <= 1'b0;
            wready        <= 1'b0;
            rvalid        <= 1'b0;
            bvalid        <= 1'b0;

            rdata         <= 32'd0;
            bresp_reg     <= 2'b00;
            rresp_reg     <= 2'b00;

            PADDR         <= 32'd0;
            PWDATA        <= 32'd0;
            PWRITE        <= 1'b0;
            PENABLE       <= 1'b0;
            PSEL          <= 1'b0;

            addr_latched  <= 32'd0;
            wdata_latched <= 32'd0;
            wstrb_latched <= 4'd0;
        end else begin
            // default pulse outputs
            arready <= 1'b0;
            awready <= 1'b0;
            wready  <= 1'b0;

            case (state)
                IDLE: begin
                    // giữ bvalid/rvalid nếu chưa handshake xong
                    bresp_reg <= 2'b00;
                    rresp_reg <= 2'b00;

                    PSEL      <= 1'b0;
                    PENABLE   <= 1'b0;
                    PWRITE    <= 1'b0;

                    if (awvalid) begin
                        awready      <= 1'b1;
                        addr_latched <= {awaddr[31:2], 2'b00};
                        state        <= WRITE_DATA;
                    end else if (arvalid) begin
                        arready      <= 1'b1;
                        addr_latched <= {araddr[31:2], 2'b00};
                        state        <= READ_SETUP;
                    end
                end

                WRITE_DATA: begin
                    wready <= 1'b1;
                    if (wvalid) begin
                        wdata_latched <= wdata;
                        wstrb_latched <= wstrb;
                        state         <= WRITE_SETUP;
                    end
                end

                WRITE_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    for (i = 0; i < 4; i = i + 1) begin
                        if (wstrb_latched[i])
                            PWDATA[i*8 +: 8] <= wdata_latched[i*8 +: 8];
                        else
                            PWDATA[i*8 +: 8] <= 8'h00;
                    end

                    state <= WRITE_ACCESS;
                end

                WRITE_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        bresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        bvalid    <= 1'b1;
                        state     <= WRITE_RESP;
                    end
                end

                WRITE_RESP: begin
                    if (bvalid && bready) begin
                        bvalid <= 1'b0;
                        PWRITE <= 1'b0;
                        state  <= IDLE;
                    end
                end

                READ_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;
                    state   <= READ_ACCESS;
                end

                READ_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        rdata     <= PRDATA;
                        rresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        rvalid    <= 1'b1;
                        state     <= READ_RESP;
                    end
                end

                READ_RESP: begin
                    if (rvalid && rready) begin
                        rvalid <= 1'b0;
                        state  <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule
*/
/* 
module bridge32 (
    input  wire        clk,
    input  wire        res_n,

    //================ AXI4-Lite READ ADDRESS =================
    input  wire        arvalid,
    input  wire [31:0] araddr,
    output reg         arready,

    //================ AXI4-Lite READ DATA ====================
    output reg  [31:0] rdata,
    output wire [1:0]  rresp,
    input  wire        rready,
    output reg         rvalid,

    //================ AXI4-Lite WRITE ADDRESS ================
    input  wire        awvalid,
    input  wire [31:0] awaddr,
    output reg         awready,

    //================ AXI4-Lite WRITE DATA ===================
    input  wire [31:0] wdata,
    input  wire [3:0]  wstrb,
    input  wire        wvalid,
    output reg         wready,

    //================ AXI4-Lite WRITE RESPONSE ===============
    input  wire        bready,
    output reg         bvalid,
    output wire [1:0]  bresp,

    //================ APB ====================================
    output reg  [31:0] PADDR,
    output reg  [31:0] PWDATA,
    input  wire [31:0] PRDATA,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL,
    input  wire        PREADY,
    input  wire        PSLVERR
);

    localparam IDLE         = 4'd0,
               WRITE_DATA   = 4'd1,
               WRITE_SETUP  = 4'd2,
               WRITE_ACCESS = 4'd3,
               WRITE_RESP   = 4'd4,
               READ_SETUP   = 4'd5,
               READ_ACCESS  = 4'd6,
               READ_RESP    = 4'd7;

    reg [3:0]  state;
    reg [31:0] addr_latched;
    reg [31:0] wdata_latched;
    reg [3:0]  wstrb_latched;
    reg [1:0]  bresp_reg;
    reg [1:0]  rresp_reg;

    integer i;

    assign bresp = bresp_reg;
    assign rresp = rresp_reg;

    always @(posedge clk or negedge res_n) begin
        if (!res_n) begin
            state         <= IDLE;

            arready       <= 1'b0;
            awready       <= 1'b0;
            wready        <= 1'b0;
            rvalid        <= 1'b0;
            bvalid        <= 1'b0;

            rdata         <= 32'd0;
            bresp_reg     <= 2'b00;
            rresp_reg     <= 2'b00;

            PADDR         <= 32'd0;
            PWDATA        <= 32'd0;
            PWRITE        <= 1'b0;
            PENABLE       <= 1'b0;
            PSEL          <= 1'b0;

            addr_latched  <= 32'd0;
            wdata_latched <= 32'd0;
            wstrb_latched <= 4'd0;
        end else begin
            //==================================================
            // DEFAULT mỗi chu kỳ
            //==================================================
            arready <= 1'b0;
            awready <= 1'b0;
            wready  <= 1'b0;

            // giữ nguyên rvalid/bvalid cho tới khi handshake xong
            // nên KHÔNG default về 0 ở đây

            // APB defaults để tránh glitch
            PSEL    <= 1'b0;
            PENABLE <= 1'b0;
            PWRITE  <= 1'b0;

            case (state)
                //==================================================
                // IDLE
                //==================================================
                IDLE: begin
                    bresp_reg <= 2'b00;
                    rresp_reg <= 2'b00;

                    if (awvalid) begin
                        awready      <= 1'b1;
                        addr_latched <= {awaddr[31:2], 2'b00};
                        state        <= WRITE_DATA;
                    end
                    else if (arvalid) begin
                        arready      <= 1'b1;
                        addr_latched <= {araddr[31:2], 2'b00};
                        state        <= READ_SETUP;
                    end
                end

                //==================================================
                // WRITE: chờ WDATA
                //==================================================
                WRITE_DATA: begin
                    wready <= 1'b1;
                    if (wvalid) begin
                        wdata_latched <= wdata;
                        wstrb_latched <= wstrb;
                        state         <= WRITE_SETUP;
                    end
                end

                //==================================================
                // WRITE SETUP: PSEL=1, PENABLE=0
                //==================================================
                WRITE_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    for (i = 0; i < 4; i = i + 1) begin
                        if (wstrb_latched[i])
                            PWDATA[i*8 +: 8] <= wdata_latched[i*8 +: 8];
                        else
                            PWDATA[i*8 +: 8] <= 8'h00;
                    end

                    state <= WRITE_ACCESS;
                end

                //==================================================
                // WRITE ACCESS: PSEL=1, PENABLE=1
                //==================================================
                WRITE_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    // giữ PWDATA ổn định trong access
                    PWDATA  <= PWDATA;

                    if (PREADY) begin
                        bresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        bvalid    <= 1'b1;
                        state     <= WRITE_RESP;
                    end
                end

                //==================================================
                // WRITE RESPONSE
                //==================================================
                WRITE_RESP: begin
                    if (bvalid && bready) begin
                        bvalid <= 1'b0;
                        state  <= IDLE;
                    end
                end

                //==================================================
                // READ SETUP: PSEL=1, PENABLE=0
                //==================================================
                READ_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;
                    state   <= READ_ACCESS;
                end

                //==================================================
                // READ ACCESS: PSEL=1, PENABLE=1
                //==================================================
                READ_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        rdata     <= PRDATA;
                        rresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        rvalid    <= 1'b1;
                        state     <= READ_RESP;
                    end
                end

                //==================================================
                // READ RESPONSE
                //==================================================
                READ_RESP: begin
                    if (rvalid && rready) begin
                        rvalid <= 1'b0;
                        state  <= IDLE;
                    end
                end

                //==================================================
                // DEFAULT
                //==================================================
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule
*/
module bridge32 (
    input  wire        clk,
    input  wire        res_n,

    //================ AXI4-Lite READ ADDRESS =================
    input  wire        arvalid,
    input  wire [31:0] araddr,
    output reg         arready,

    //================ AXI4-Lite READ DATA ====================
    output reg  [31:0] rdata,
    output wire [1:0]  rresp,
    input  wire        rready,
    output reg         rvalid,

    //================ AXI4-Lite WRITE ADDRESS ================
    input  wire        awvalid,
    input  wire [31:0] awaddr,
    output reg         awready,

    //================ AXI4-Lite WRITE DATA ===================
    input  wire [31:0] wdata,
    input  wire [3:0]  wstrb,
    input  wire        wvalid,
    output reg         wready,

    //================ AXI4-Lite WRITE RESPONSE ===============
    input  wire        bready,
    output reg         bvalid,
    output wire [1:0]  bresp,

    //================ APB ====================================
    output reg  [31:0] PADDR,
    output reg  [31:0] PWDATA,
    input  wire [31:0] PRDATA,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL,
    input  wire        PREADY,
    input  wire        PSLVERR
);

    localparam IDLE         = 4'd0,
               WRITE_DATA   = 4'd1,
               WRITE_SETUP  = 4'd2,
               WRITE_ACCESS = 4'd3,
               WRITE_RESP   = 4'd4,
               READ_SETUP   = 4'd5,
               READ_ACCESS  = 4'd6,
               READ_RESP    = 4'd7;

    reg [3:0]  state;
    reg [31:0] addr_latched;
    reg [31:0] wdata_latched;
    reg [3:0]  wstrb_latched;
    reg [1:0]  bresp_reg;
    reg [1:0]  rresp_reg;

    integer i;

    assign bresp = bresp_reg;
    assign rresp = rresp_reg;

    always @(posedge clk or negedge res_n) begin
        if (!res_n) begin
            state         <= IDLE;

            arready       <= 1'b0;
            awready       <= 1'b0;
            wready        <= 1'b0;
            rvalid        <= 1'b0;
            bvalid        <= 1'b0;

            rdata         <= 32'd0;
            bresp_reg     <= 2'b00;
            rresp_reg     <= 2'b00;

            PADDR         <= 32'd0;
            PWDATA        <= 32'd0;
            PWRITE        <= 1'b0;
            PENABLE       <= 1'b0;
            PSEL          <= 1'b0;

            addr_latched  <= 32'd0;
            wdata_latched <= 32'd0;
            wstrb_latched <= 4'd0;
        end else begin
            //================ DEFAULT mỗi chu kỳ ================
            arready <= 1'b0;
            awready <= 1'b0;
            wready  <= 1'b0;

            // rvalid / bvalid giữ nguyên cho tới khi AXI handshake xong
            // nên không default về 0 ở đây

            // mặc định APB ở idle, state nào cần sẽ set lại
            PSEL    <= 1'b0;
            PENABLE <= 1'b0;
            PWRITE  <= 1'b0;

            case (state)

                //==================================================
                // IDLE
                //==================================================
                IDLE: begin
                    bresp_reg <= 2'b00;
                    rresp_reg <= 2'b00;

                    if (awvalid) begin
                        awready      <= 1'b1;
                        addr_latched <= {awaddr[31:2], 2'b00};
                        state        <= WRITE_DATA;
                    end
                    else if (arvalid) begin
                        arready      <= 1'b1;
                        addr_latched <= {araddr[31:2], 2'b00};
                        state        <= READ_SETUP;
                    end
                end

                //==================================================
                // WRITE_DATA: chờ WDATA từ AXI
                //==================================================
                WRITE_DATA: begin
                    wready <= 1'b1;
                    if (wvalid) begin
                        wdata_latched <= wdata;
                        wstrb_latched <= wstrb;
                        state         <= WRITE_SETUP;
                    end
                end

                //==================================================
                // WRITE_SETUP: APB setup phase
                // PSEL=1, PENABLE=0
                //==================================================
                WRITE_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    for (i = 0; i < 4; i = i + 1) begin
                        if (wstrb_latched[i])
                            PWDATA[i*8 +: 8] <= wdata_latched[i*8 +: 8];
                        else
                            PWDATA[i*8 +: 8] <= 8'h00;
                    end

                    state <= WRITE_ACCESS;
                end

                //==================================================
                // WRITE_ACCESS: APB access phase
                // PSEL=1, PENABLE=1
                // nếu PREADY=1 thì transaction complete
                //==================================================
                WRITE_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWDATA  <= PWDATA;      // giữ ổn định
                    PWRITE  <= 1'b1;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        bresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        bvalid    <= 1'b1;

                        // kết thúc APB transaction
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;
                        PWRITE    <= 1'b0;

                        state     <= WRITE_RESP;
                    end
                end

                //==================================================
                // WRITE_RESP: trả BVALID cho AXI
                //==================================================
                WRITE_RESP: begin
                    if (bvalid && bready) begin
                        bvalid <= 1'b0;
                        state  <= IDLE;
                    end
                end

                //==================================================
                // READ_SETUP: APB setup phase
                // PSEL=1, PENABLE=0
                //==================================================
                READ_SETUP: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b0;

                    state   <= READ_ACCESS;
                end

                //==================================================
                // READ_ACCESS: APB access phase
                // PSEL=1, PENABLE=1
                // nếu PREADY=1 thì transaction complete
                //==================================================
                READ_ACCESS: begin
                    PADDR   <= addr_latched;
                    PWRITE  <= 1'b0;
                    PSEL    <= 1'b1;
                    PENABLE <= 1'b1;

                    if (PREADY) begin
                        rdata     <= PRDATA;
                        rresp_reg <= PSLVERR ? 2'b10 : 2'b00;
                        rvalid    <= 1'b1;

                        // kết thúc APB transaction
                        PSEL      <= 1'b0;
                        PENABLE   <= 1'b0;

                        state     <= READ_RESP;
                    end
                end

                //==================================================
                // READ_RESP: giữ RVALID cho tới khi AXI nhận xong
                //==================================================
                READ_RESP: begin
                    if (rvalid && rready) begin
                        rvalid <= 1'b0;
                        state  <= IDLE;
                    end
                end

                //==================================================
                // DEFAULT
                //==================================================
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule