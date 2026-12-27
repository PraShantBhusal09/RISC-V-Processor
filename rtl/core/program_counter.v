`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2026 09:28:03 PM
// Design Name: 
// Module Name: program_counter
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

module program_counter(
    input wire clk,
    input wire rst,
    input wire [31:0] pc_next,
    output reg [31:0] pc
);

always @(posedge clk or negedge rst) begin
    if (rst == 1'b0)
        pc <= 32'b0;
    else
        pc <= pc_next;
end

endmodule
