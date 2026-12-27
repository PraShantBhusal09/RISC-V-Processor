`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 10:01:40 PM
// Design Name: 
// Module Name: riscv_processor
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



module riscv_processor(
    input  wire        clk,
    input  wire        rst,            // active-low reset

    output wire [31:0] pc_out,
    output wire [31:0] instruction_out,
    output wire [31:0] alu_result_out,
    output wire [31:0] write_data_out,

    input  wire [4:0]  debug_reg_addr,
    output wire [31:0] debug_reg_data,

    output wire [31:0] debug_pc_next
);

    // Internal signals

    wire [31:0] pc;
    wire [31:0] pc_next;
    wire [31:0] pc_plus4;
    wire [31:0] instruction;

    wire [6:0]  opcode;
    wire [4:0]  rd;
    wire [2:0]  funct3;
    wire [4:0]  rs1;
    wire [4:0]  rs2;
    wire [6:0]  funct7;

    wire        reg_write;
    wire        alu_src;
    wire        mem_read;
    wire        mem_write;
    wire [1:0]  result_src;
    wire        branch;
    wire        jump;

    wire [31:0] rd1;
    wire [31:0] rd2;

    wire [31:0] imm;
    reg  [2:0]  imm_sel;

    wire [4:0]  alu_sel;
    wire [31:0] alu_input_b;
    wire [31:0] alu_result;
    wire        carry;

    wire [31:0] mem_read_data;
    wire [31:0] write_data;

    wire        branch_taken;


    // Program Counter
    
    program_counter pc_unit (
        .clk(clk),
        .rst(rst),
        .pc_next(pc_next),
        .pc(pc)
    );

    assign pc_plus4 = pc + 32'd4;

   
    // Instruction Memory
 
    instruction_memory imem (
        .addr(pc),
        .instruction(instruction)
    );

    
    // Instruction Decoder
   
    instruction_decoder decoder (
        .instruction(instruction),
        .opcode(opcode),
        .rd(rd),
        .funct3(funct3),
        .rs1(rs1),
        .rs2(rs2),
        .funct7(funct7)
    );

    // Control Unit
       control_unit control (
        .opcode(opcode),
        .reg_write(reg_write),
        .alu_src(alu_src),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .result_src(result_src),
        .branch(branch),
        .jump(jump)
    );

    // Register File
      reg_file rf (
        .clk(clk),
        .rst(rst),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .wd(write_data),
        .en(reg_write),
        .rd1(rd1),
        .rd2(rd2),
        .debug_addr(debug_reg_addr),
        .debug_data(debug_reg_data)
    );

  
    // Immediate Generator Selection
  
    always @(*) begin
        case (opcode)
            7'b0100011: imm_sel = 3'b001; // S-type
            7'b1100011: imm_sel = 3'b010; // B-type
            7'b0110111: imm_sel = 3'b011; // U-type LUI
            7'b0010111: imm_sel = 3'b011; // U-type AUIPC
            7'b1101111: imm_sel = 3'b100; // J-type
            default:    imm_sel = 3'b000; // I-type
        endcase
    end

      // Immediate Generator
    immediate_generator imm_gen (
        .instruction(instruction),
        .sel(imm_sel),
        .imm(imm)
    );

    // ALU Control
      Alu_control alu_ctrl (
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .alu_sel(alu_sel)
    );

   
    // ALU
    assign alu_input_b = alu_src ? imm : rd2;

    alu alu_unit (
        .A(rd1),
        .B(alu_input_b),
        .sel(alu_sel),
        .Z(alu_result),
        .carry(carry)
    );

    // Data Memory
    data_memory dmem (
        .clk(clk),
        .mem_write(mem_write),
        .addr(alu_result),
        .write_data(rd2),
        .read_data(mem_read_data)
    );

    // Write Back Multiplexer
      assign write_data =
        (result_src == 2'b00) ? alu_result :
        (result_src == 2'b01) ? mem_read_data :
        (result_src == 2'b10) ? pc_plus4 :
                                32'b0;

    // Branch and Jump Control
       branch_control branch_unit (
        .pc(pc),
        .imm(imm),
        .rs1_data(rd1),
        .rs2_data(rd2),
        .opcode(opcode),
        .funct3(funct3),
        .branch(branch),
        .jump(jump),
        .branch_taken(branch_taken),
        .pc_next(pc_next)
    );


    // Debug Outputs
      assign pc_out          = pc;
    assign instruction_out = instruction;
    assign alu_result_out  = alu_result;
    assign write_data_out  = write_data;
    assign debug_pc_next   = pc_next;

endmodule

