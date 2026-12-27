`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 02:49:10 PM
// Design Name: 
// Module Name: tb_main_control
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


module main_control_tb;

    reg [6:0] opcode;

wire reg_write;
    wire mem_write;
    wire mem_read;
    wire alu_src;
    wire mem_to_reg;
    wire branch;
    wire jump;
    wire [2:0] imm_sel;

main_control uut (
        .opcode(opcode),
        .reg_write(reg_write),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .alu_src(alu_src),
        .mem_to_reg(mem_to_reg),
        .branch(branch),
        .jump(jump),
        .imm_sel(imm_sel)
    );

    initial begin

// R-type
        opcode = 7'b0110011;
        #10;

// I-type
        opcode = 7'b0010011;
        #10;

// LW
        opcode = 7'b0000011;
        #10;

// SW
        opcode = 7'b0100011;
        #10;

// Branch
        opcode = 7'b1100011;
        #10;

// Invalid instruction
        opcode = 7'b1111111;
        #10;

        $finish;

    end

initial begin
        $monitor("Time=%0t Opcode=%b RegWrite=%b MemWrite=%b ALUSrc=%b MemToReg=%b Branch=%b ImmSel=%b",
                 $time, opcode, reg_write, mem_write,
                 alu_src, mem_to_reg, branch, imm_sel);
    end

endmodule