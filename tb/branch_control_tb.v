`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 09:48:07 PM
// Design Name: 
// Module Name: branch_control_tb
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


module branch_control_tb;

    reg [31:0] pc;
    reg [31:0] imm;

    reg [31:0] rs1_data;
    reg [31:0] rs2_data;

    reg [6:0] opcode;
    reg [2:0] funct3;

    reg branch;
    reg jump;

    wire branch_taken;
    wire [31:0] pc_next;

    branch_control uut (
        .pc(pc),
        .imm(imm),
        .rs1_data(rs1_data),
        .rs2_data(rs2_data),
        .opcode(opcode),
        .funct3(funct3),
        .branch(branch),
        .jump(jump),
        .branch_taken(branch_taken),
        .pc_next(pc_next)
    );

    initial begin

        // Initial values
        pc = 32'd100;
        imm = 32'd16;
        rs1_data = 32'd10;
        rs2_data = 32'd10;
        opcode = 7'b1100011;
        branch = 1'b0;
        jump = 1'b0;

        // Normal execution
        #10;

        // BEQ: 10 == 10
        branch = 1'b1;
        funct3 = 3'b000;
        #10;

        // BNE: 10 != 10
        funct3 = 3'b001;
        #10;

        // BNE: 10 != 5
        rs2_data = 32'd5;
        #10;

        // BLT: 10 < 20 (signed)
        funct3 = 3'b100;
        rs2_data = 32'd20;
        #10;

        // BGE: 10 >= 20 (signed)
        funct3 = 3'b101;
        #10;

        // BLTU: 10 < 20 (unsigned)
        funct3 = 3'b110;
        #10;

        // BGEU: 10 >= 20 (unsigned)
        funct3 = 3'b111;
        #10;

        // JAL
        branch = 1'b0;
        jump = 1'b1;
        opcode = 7'b1101111;
        #10;

        // JALR
        opcode = 7'b1100111;
        rs1_data = 32'd200;
        imm = 32'd12;
        #10;

        // Finish simulation
        jump = 1'b0;
        #10;

        $finish;

    end

endmodule

    



