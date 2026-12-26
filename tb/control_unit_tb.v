`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 04:30:57 PM
// Design Name: 
// Module Name: control_unit_tb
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


module control_unit_tb;

    reg [6:0] opcode;

    wire reg_write;
    wire alu_src;
    wire mem_read;
    wire mem_write;
    wire result_src;
    wire branch;
    wire jump;

    control_unit uut (
        .opcode(opcode),
        .reg_write(reg_write),
        .alu_src(alu_src),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .result_src(result_src),
        .branch(branch),
        .jump(jump)
    );

    initial begin

        // R-type
        opcode = 7'b0110011;
        #10;

        // I-type
        opcode = 7'b0010011;
        #10;

        // Load
        opcode = 7'b0000011;
        #10;

        // Store
        opcode = 7'b0100011;
        #10;

        // Branch
        opcode = 7'b1100011;
        #10;

        // JAL
        opcode = 7'b1101111;
        #10;

        // JALR
        opcode = 7'b1100111;
        #10;

        // Invalid opcode
        opcode = 7'b1111111;
        #10;

        $finish;

    end

endmodule

