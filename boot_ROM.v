/* 
LE DAI PHONG
SINH VIEN NAM 4 HCMUS 
DATE 29/03/2026 
*/

module boot_ROM(addr,inst);
    input [31:0] addr; // ROM address
    output [31:0] inst;// ROM content = ROM[a]

    reg [31:0] rom [4096]; // ROM cells: 4KB = 4 * 1024 
    
    assign inst = rom[(addr>>2)]; // Use 6-bit word address to read ROM
endmodule


