`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/22/2026 12:34:34 AM
// Design Name: 
// Module Name: instruction_memory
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




`timescale 1ns / 1ps

module instruction_memory(
    input  [31:0] addr,
    output reg [31:0] instruction
);

    // 64 words, each containing 32 bits
    reg [31:0] mem [0:63];

    integer i;

    initial begin
        // Initialize all memory locations with NOP
        for (i = 0; i < 64; i = i + 1) begin
            mem[i] = 32'h00000013;
        end

        // Program instructions
        mem[0] = 32'h00500093; // addi x1, x0, 5
        mem[1] = 32'h00a00113; // addi x2, x0, 10
        mem[2] = 32'h002081b3; // add  x3, x1, x2
        mem[3] = 32'h00310233; // add  x4, x2, x3
        mem[4] = 32'h402082b3; // sub  x5, x1, x2
    end

    // Read instruction using word address
    always @(*) begin
        if ((addr[1:0] != 2'b00) || (addr[31:8] != 24'b0))
            instruction = 32'h00000013;
        else
            instruction = mem[addr[7:2]];//We have 64 memory locations, so we need 6 bits to select one location
    end

endmodule