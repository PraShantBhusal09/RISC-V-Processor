`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 02:46:48 PM
// Design Name: 
// Module Name: main_control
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

module main_control(
    input  [6:0] opcode,

    output reg       reg_write,
    output reg       mem_write,
    output reg       mem_read,
    output reg       alu_src,
    output reg       mem_to_reg,
    output reg       branch,
    output reg       jump,
    output reg [2:0] imm_sel
);

   
    localparam I_TYPE = 3'b000;
    localparam S_TYPE = 3'b001;
    localparam B_TYPE = 3'b010;

    always @(*) begin

        
        reg_write = 1'b0;
        mem_write = 1'b0;
        mem_read  = 1'b0;
        alu_src   = 1'b0;
        mem_to_reg = 1'b0;
        branch    = 1'b0;
        jump      = 1'b0;
        imm_sel   = I_TYPE;

        case (opcode)

           
            7'b0110011: begin
                reg_write = 1'b1;
                alu_src   = 1'b0;
            end

           
            7'b0010011: begin
                reg_write = 1'b1;
                alu_src   = 1'b1;
                imm_sel   = I_TYPE;
            end

            // Load instructions (LW)
            7'b0000011: begin
                reg_write  = 1'b1;
                mem_read   = 1'b1;
                alu_src    = 1'b1;
                mem_to_reg = 1'b1;
                imm_sel    = I_TYPE;
            end

          
            7'b0100011: begin
                mem_write = 1'b1;
                alu_src   = 1'b1;
                imm_sel   = S_TYPE;
            end

           
            7'b1100011: begin
                branch  = 1'b1;
                alu_src = 1'b0;
                imm_sel = B_TYPE;
            end

            default: begin
                
            end

        endcase

    end

endmodule

