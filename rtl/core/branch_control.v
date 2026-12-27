`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 09:47:15 PM
// Design Name: 
// Module Name: branch_control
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


module branch_control (

    input wire [31:0] pc,
    input wire [31:0] imm,

    input wire [31:0] rs1_data,
    input wire [31:0] rs2_data,

    input wire [6:0] opcode,
    input wire [2:0] funct3,

    input wire branch,
    input wire jump,

    output reg branch_taken,
    output reg [31:0] pc_next

);

    always @(*) begin

        // Default: execute next instruction
        pc_next = pc + 32'd4;
        branch_taken = 1'b0;

        // Branch instructions
        if (branch) begin

            case (funct3)

                3'b000: begin
                    branch_taken = (rs1_data == rs2_data);
                end

                3'b001: begin
                    branch_taken = (rs1_data != rs2_data);
                end

                3'b100: begin
                    branch_taken = ($signed(rs1_data) < $signed(rs2_data));
                end

                3'b101: begin
                    branch_taken = ($signed(rs1_data) >= $signed(rs2_data));
                end

                3'b110: begin
                    branch_taken = (rs1_data < rs2_data);
                end

                3'b111: begin
                    branch_taken = (rs1_data >= rs2_data);
                end

                default: begin
                    branch_taken = 1'b0;
                end

            endcase

            if (branch_taken) begin
                pc_next = pc + imm;
            end

        end

        // Jump instructions
        if (jump) begin

            // JALR
            if (opcode == 7'b1100111) begin
                pc_next = (rs1_data + imm) & 32'hFFFFFFFE;
            end

            // JAL
            else begin
                pc_next = pc + imm;
            end

        end

    end

endmodule
