`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/11/2026 11:22:41 PM
// Design Name: 
// Module Name: reg_file
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module reg_file(
    input  wire        clk,
    input  wire        rst,         // active-low reset
    input  wire [4:0]  rs1,         // source register 1
    input  wire [4:0]  rs2,         // source register 2
    input  wire [4:0]  rd,          // destination register
    input  wire [31:0] wd,          // write data
    input  wire        en,          // write enable

    output wire [31:0] rd1,         // read data 1
    output wire [31:0] rd2,         // read data 2

    input  wire [4:0]  debug_addr,  // debug read address
    output wire [31:0] debug_data   // debug read data
);

    reg [31:0] registers [0:31];
    integer i;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'b0;
        end
        else if (en && (rd != 5'd0)) begin
            registers[rd] <= wd;
        end
    end

    // x0 always reads as zero
    assign rd1        = (rs1 == 5'd0)        ? 32'b0 : registers[rs1];
    assign rd2        = (rs2 == 5'd0)        ? 32'b0 : registers[rs2];
    assign debug_data = (debug_addr == 5'd0) ? 32'b0 : registers[debug_addr];

endmodule