`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2026 12:07:47 AM
// Design Name: 
// Module Name: instruction_decoder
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


module instruction_decoder(

    input wire [31:0] instruction,

    output wire [6:0] opcode,
    output wire [4:0] rd,
    output wire [2:0] funct3,
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [6:0] funct7

);

    // Instruction opcode
    assign opcode = instruction[6:0];

    // Destination register
    assign rd = instruction[11:7];

    // Function fields
    assign funct3 = instruction[14:12];
    assign funct7 = instruction[31:25];

    // Source registers
    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];

endmodule
